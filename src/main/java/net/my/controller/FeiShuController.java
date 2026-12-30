package net.my.controller;

import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Base64;


/**
 * 通过飞书发送通知
 */
@RestController
@RequestMapping("/feishu")
@Slf4j
public class FeiShuController {

    // 1. 替换为你的飞书机器人 Webhook 地址
    private static final String WEBHOOK_URL = "https://open.feishu.cn/open-apis/bot/v2/hook/0df41424-55b4-4cb6-8180-54e265587db3";
    // 2. 替换为飞书机器人安全设置中生成的签名密钥 (Secret)
    private static final String SECRET = "bIGzY6LKdFURrHmw6eKLIg";


    @GetMapping("/test")
    public void test() {
        log.info("test start...");
        sendSignedTextMessage("JDK 8 兼容版测试消息！");
        log.info("test end...");
    }


    public static void main(String[] args) {
        sendSignedTextMessage("JDK 8 兼容版测试消息！");
    }

    public static void sendSignedTextMessage(String content) {
        HttpURLConnection conn = null;
        try {
            long timestamp = System.currentTimeMillis() / 1000;
            String sign = genSign(SECRET, timestamp);

            String jsonPayload = String.format(
                    "{\"timestamp\":\"%d\",\"sign\":\"%s\",\"msg_type\":\"text\",\"content\":{\"text\":\"%s\"}}",
                    timestamp,
                    sign,
                    escapeJson(String.format("【通知】%s", content))
            );

            URL url = new URL(WEBHOOK_URL);
            conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            conn.setConnectTimeout(5000);
            conn.setReadTimeout(5000);
            conn.setRequestProperty("Content-Type", "application/json; charset=utf-8");

            // 写入请求体
            try (OutputStream os = conn.getOutputStream()) {
                os.write(jsonPayload.getBytes(StandardCharsets.UTF_8));
            }

            // 读取响应结果
            try (BufferedReader br = new BufferedReader(
                    new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8))) {
                StringBuilder response = new StringBuilder();
                String line;
                while ((line = br.readLine()) != null) {
                    response.append(line);
                }
                System.out.println("飞书响应结果: " + response);
            }

        } catch (Exception e) {
            System.err.println("飞书消息推送失败: " + e.getMessage());
            e.printStackTrace();
        } finally {
            if (conn != null) {
                conn.disconnect();
            }
        }
    }

    private static String genSign(String secret, long timestamp) throws Exception {
        String stringToSign = timestamp + "\n" + secret;
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(new SecretKeySpec(stringToSign.getBytes(StandardCharsets.UTF_8), "HmacSHA256"));
        byte[] signData = mac.doFinal(new byte[]{});
        return Base64.getEncoder().encodeToString(signData);
    }

    private static String escapeJson(String text) {
        if (text == null) {
            return "";
        }
        return text.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                .replace("\t", "\\t");
    }
}
