package Version.Company.interfaces;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import Version.Company.models.Company;
import Version.Company.repositories.CompanyRepository;
import Version.Company.services.CompanyService;

@Service
public class CompanyServiceImpl implements CompanyService {
    
    @Autowired
    private CompanyRepository repository;

    @Override
    public List<Company> listar() {
        return repository.findAll();
    }

    @Override
    public Company obtenerPorId(Integer id) {
        return repository.findById(id).orElse(null);
    }

    @Override
    public Company guardar(Company company) {
        return repository.save(company);
    }

    @Override
    public Company actualizar(Integer id, Company company) {
        Company existente = repository.findById(id).orElse(null);
        if (existente != null) {
            existente.setCodigoCompany(company.getCodigoCompany());
            existente.setNameCompany(company.getNameCompany());
            existente.setDescriptionCompany(company.getDescriptionCompany());
            return repository.save(existente);
        }
        return null;
    }

    @Override
    public void eliminar(Integer id) {
        repository.deleteById(id);
    }
}
