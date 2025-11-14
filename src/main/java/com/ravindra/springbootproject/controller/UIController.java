package com.ravindra.springbootproject.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class UIController {

    @GetMapping("/")
    public String home() {
        return "dashboard";
    }

    @GetMapping("/reports")
    public String reports() {
        return "dashboard"; // or a separate reports.html if you have one
    }
}