package springmvc.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import java.util.ArrayList;
import java.util.List;

@Controller
public class HomeController {

    @RequestMapping("/")
    public String defaultUrl(){
        return "redirect:/home";
    }
    @RequestMapping("/home")
    public String home(Model model) {
        model.addAttribute("name", "Venom");
        model.addAttribute("id", 101);

        List<String> things = new ArrayList<String>();
        things.add("rice");
        things.add("pulse");
        things.add("vegies");

        model.addAttribute("things", things);
        return "index";
    }
    @RequestMapping("/about")
    public String about() {
        return "about";
    }
    @RequestMapping("/services")
    public String services() {
        return "services";
    }
    @RequestMapping("/help")
    public ModelAndView help() {
        ModelAndView modelAndView = new ModelAndView();
        modelAndView.addObject("help", "How can I help you with your problem");
        List<String> things = new ArrayList<String>();
        things.add("rice");
        things.add("pulse");
        things.add("vegies");
        modelAndView.addObject("things",things);
        modelAndView.setViewName("help");
        return modelAndView;
    }
}
