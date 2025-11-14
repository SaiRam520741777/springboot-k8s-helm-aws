package com.ravindra.springbootproject.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.Arrays;
import java.util.List;

@Controller
public class CareersController {

    @GetMapping("/careers")
    public String showCareers(Model model) {
        List<String> openings = Arrays.asList("DevOps Engineer", "UI Designer", "Cloud Architect");
        model.addAttribute("openings", openings);
        System.out.println("✅ CareersController is working");
        return "careers";
    }

    @PostMapping("/careers/apply")
    public String apply(@RequestParam String name,
                        @RequestParam String email,
                        @RequestParam String role) {
        System.out.println("🌱 Application received: " + name + " for " + role);
        return "confirmation";
    }
}