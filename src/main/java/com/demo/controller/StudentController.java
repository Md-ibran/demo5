package com.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.demo.dto.StudentDto;
import com.demo.entity.Student;
import com.demo.repository.StudentRepository;
import com.demo.service.StudentService;

@Controller
public class StudentController {

    private final StudentRepository studentRepository;
	
	@Autowired
	private StudentService studentService;

    StudentController(StudentRepository studentRepository) {
        this.studentRepository = studentRepository;
    }
	
	@RequestMapping("/view")
	public String viewStudent(Student student) {
		return "admission";
		
	}
	
	@RequestMapping("/save")
	public String saveStudent(
			@ModelAttribute StudentDto dto
			,ModelMap model) {
		
	
		model.addAttribute("psg", "Your Registration Successfull");
		studentService.saveEmployee(dto);
		return "admission";
		
	}

}
