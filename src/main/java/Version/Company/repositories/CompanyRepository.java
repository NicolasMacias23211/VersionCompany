package Version.Company.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import Version.Company.models.Company;

@Repository
public interface CompanyRepository extends JpaRepository<Company, Integer> {
    //esto es un repositorio de JPA que hereda de JpaRepository
    //no es necesario definir métodos adicionales a menos que se requieran consultas personalizadas
    //JpaRepository ya proporciona métodos como findAll(), findById(), save(), deleteById(), etc.
}
