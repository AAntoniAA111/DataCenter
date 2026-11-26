package br.datasafe;

import br.datasafe.util.Conexao;
import br.datasafe.seguranca.CriptoService;
import br.datasafe.seguranca.SenhaHasher;

public class Main {
    public static void main(String[] args) {
        Conexao.criarEsquema();
        System.out.println("Banco criado com sucesso!");

        String salt = SenhaHasher.gerarSalt();
        String hash = SenhaHasher.gerarHash("Senha@123", salt);
        System.out.println("Hash: " + hash);
        System.out.println("Senha correta? " + SenhaHasher.verificar("Senha@123", salt, hash));
        System.out.println("Senha errada?  " + SenhaHasher.verificar("outra", salt, hash));

        CriptoService cripto = new CriptoService();
        String cifrado = cripto.criptografar("123.456.789-00");
        System.out.println("CPF cifrado: " + cifrado);
        System.out.println("CPF de volta: " + cripto.descriptografar(cifrado));
    }
}