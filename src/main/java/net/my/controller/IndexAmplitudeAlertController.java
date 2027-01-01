package net.my.controller;

import lombok.extern.slf4j.Slf4j;
import net.my.mapper.AgStrategyMapper;
import net.my.pojo.BaseResponse;
import net.my.pojo.RestGeneralResponse;
import net.my.pojo.SpecialCarePoJo2;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.CollectionUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.stream.Collectors;

/** Alerts when an index's latest daily amplitude is among its largest in 180 trading days. */
@RestController
@RequestMapping("/index-amplitude-alert")
@Slf4j
public class IndexAmplitudeAlertController {

    @Autowired
    private AgStrategyMapper mapper;

    /** Manually run the daily index amplitude check. */
    @GetMapping("/check")
    public BaseResponse check() {
        List<SpecialCarePoJo2> matches = mapper.queryIndexAmplitudeTop3In180Days();
        if (CollectionUtils.isEmpty(matches)) {
            return RestGeneralResponse.of(matches);
        }

        String message = "指数日振幅进入近180个交易日前三：\n" + matches.stream()
                .map(item -> item.getDate() + " " + item.getStockCode() + " " + item.getLast()
                        + "；" + item.getRatioB())
                .collect(Collectors.joining("\n"));
        FeiShuController.sendSignedTextMessage(message);
        log.info("指数振幅预警已发送，命中数量={}", matches.size());
        return RestGeneralResponse.of(matches);
    }
}
