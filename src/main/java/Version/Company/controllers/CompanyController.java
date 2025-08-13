package Version.Company.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import Version.Company.models.Company;
import Version.Company.services.CompanyService;

@RestController
@RequestMapping("/companies")
public class CompanyController {

    @Autowired
    private CompanyService CompanyService;

    @GetMapping
    public List<Company> listar() {
        return CompanyService.listar();
    }

    @GetMapping("/{id}")
    public Company obtenerPorId(@PathVariable Integer id) {
        return CompanyService.obtenerPorId(id);
    }

    @PostMapping
    public Company guardar(@RequestBody Company company) {
        return CompanyService.guardar(company);
    }

    @PutMapping("/{id}")
    public Company actualizar(@PathVariable Integer id, @RequestBody Company company) {
        return CompanyService.actualizar(id, company);
    }

    @DeleteMapping("/{id}")
    public void eliminar(@PathVariable Integer id) {
        CompanyService.eliminar(id);
    }
}
