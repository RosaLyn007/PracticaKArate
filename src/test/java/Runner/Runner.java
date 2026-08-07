package Runner;

import com.intuit.karate.junit5.Karate;

public class Runner {
    @Karate.Test
    Karate testUsers() {
        // Corre TODOS los .feature que encuentre dentro de la carpeta 'resources'
        return Karate.run("classpath:");
    }
}
