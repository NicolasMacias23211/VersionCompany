package Version.Company.services;

import java.util.List;

import org.springframework.stereotype.Service;

import Version.Company.models.Company;

@Service
public interface CompanyService {
    List<Company> listar();
    Company obtenerPorId(Integer id);
    Company guardar(Company company);
    Company actualizar(Integer id, Company company);
    void eliminar(Integer id);
}