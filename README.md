# Relatório da Atividade Prática: Salvando Preferências no App

## 1. Como foi o desenvolvimento
Para começar, criei o projeto no Flutter e adicionei o pacote `shared_preferences` nas dependências. Em seguida, montei a tela do aplicativo, colocando as opções que a atividade pedia: um botão (Switch) para o modo escuro, um campo de texto para o nome de usuário e uma barra deslizante (Slider) para ajustar o tamanho da fonte.

Por último, implementei a lógica principal: fiz um método para salvar essas escolhas no celular quando eu clicasse no botão "Salvar", e outro método para buscar e carregar essas mesmas escolhas assim que o aplicativo fosse aberto.

## 2. Dificuldades que encontrei (e como resolvi)
Durante a atividade, tive alguns pequenos desafios, mas consegui resolver todos:

* **Campo de texto:** No começo, tive um problema para fazer o nome de usuário aparecer no campo de texto quando o app abria. Descobri que precisava usar um "controlador" (`TextEditingController`) para conseguir manipular o texto pelo código. Também aprendi que é importante "limpar" esse controlador quando a tela é fechada para o aplicativo não ficar pesado.
* **Carregar dados sem travar a tela:** Achei um pouco confuso no início entender como o app buscava os dados salvos. Percebi que precisava usar `async/await` para o app carregar as coisas em segundo plano (sem travar a tela) e o `setState` para atualizar a interface assim que os dados fossem lidos.
