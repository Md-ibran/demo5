package com.demo.service;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.demo.dto.StudentDto;
import com.demo.entity.Location;
import com.demo.entity.Student;
import com.demo.repository.LocationRepository;
import com.demo.repository.StudentRepository;

@Service
public class StudentService {
	
	@Autowired
	private StudentRepository studentRepository;
	
	@Autowired
	private LocationRepository locationRepository;
	
	public void saveEmployee(StudentDto dto) {
		Student s = new Student();
		BeanUtils.copyProperties(dto, s);
		studentRepository.save(s);
		
		Location l = new Location();
		BeanUtils.copyProperties(dto, l);
		locationRepository.save(l);
		
		
		
	}
	
	

}
