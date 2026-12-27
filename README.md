# ARK: Survival Ascended — Guia e Pacote de Otimização (UE5)

Pacote prático e testado para deixar o **ARK: Survival Ascended (ASA)** muito mais fluido, reduzir travamentos (stutters) de VRAM/RAM e **acelerar drasticamente as atualizações na Steam** que demoram horas mesmo tendo poucos megabytes.

> **Seguro e reversível:** o instalador cria backup automático do seu `Engine.ini` original, **não apaga seus saves, mods, controles ou configurações pessoais**, e inclui script de restauração em 1 clique.

---

## Conteúdo do Repositório

| Arquivo | Para que serve |
| :--- | :--- |
| `Aplicar_Otimizacao_ARK.bat` | Instalador em 1 clique: faz backup do seu `Engine.ini`, aplica a seção `[SystemSettings]` otimizada preservando seus plugins/mapas e protege o arquivo como *Somente Leitura*. |
| `Engine_SystemSettings.ini` | Bloco `[SystemSettings]` limpo e testado na UE5.4+ (sem comandos que causam crash na inicialização). |
| `Restaurar_Backup_ARK.bat` | Restaura seu `Engine.ini` original em 1 clique. |
| `Comandos_Console_Rapidos.txt` | Comandos prontos para colar no console do jogo (`~` ou `'`) para alternar entre **Fluido + Bonito**, **FPS Máximo** ou reativar nuvens. |
| `Acelerar_Atualizacoes_Steam.ps1` | Script PowerShell (Administrador) que adiciona exclusões no Windows Defender para as pastas de download/patch do ARK na Steam. |

---

## Como Usar (Passo a Passo)

### 1. Baixar o pacote
1. Clique no botão verde **`<> Code`** no topo desta página → **`Download ZIP`**.
2. Extraia o arquivo `.zip` em qualquer pasta do seu PC (por exemplo, na Área de Trabalho).

### 2. Aplicar a otimização de FPS
1. **Feche o ARK: Survival Ascended** completamente.
2. Dê **2 cliques** em **`Aplicar_Otimizacao_ARK.bat`**.
3. O script encontra a pasta do ARK automaticamente (ou pede o caminho caso o jogo esteja em outro disco), cria uma pasta `Backup_Original`, aplica a otimização no `Engine.ini` e protege o arquivo para o jogo não resetar.

> **Instalação manual (opcional):** abra `Engine_SystemSettings.ini`, copie todo o conteúdo e cole no final do seu arquivo:
> `...\Steam\steamapps\common\ARK Survival Ascended\ShooterGame\Saved\Config\Windows\Engine.ini`
> Depois, clique com o botão direito em `Engine.ini` → **Propriedades** → marque **Somente leitura** → **OK**.

### 3. Ajustar o `r.Streaming.PoolSize` para a VRAM da sua placa (opcional)
Por padrão, `Engine_SystemSettings.ini` vem configurado para placas de **8 GB de VRAM** (`r.Streaming.PoolSize=3072`, ideal para RTX 3060 Ti, RTX 3070, RTX 3070 Ti, RTX 4060, RX 6600 XT, etc.).

Se a sua placa tiver outra quantidade de VRAM, edite apenas essa linha em `Engine_SystemSettings.ini` antes de rodar o `.bat`:
- **6 GB VRAM:** `r.Streaming.PoolSize=2048`
- **8 GB VRAM (padrão):** `r.Streaming.PoolSize=3072`
- **12 GB VRAM:** `r.Streaming.PoolSize=4096`
- **16 GB+ VRAM:** `r.Streaming.PoolSize=6144`

---

## Dicas de Configurações Extras (Fazem Muita Diferença)

### 1. Opções de Inicialização na Steam
Na Steam: botão direito em **ARK: Survival Ascended** → **Propriedades** → **Geral** → **Opções de inicialização** e cole:
```text
-USEALLAVAILABLECORES -high -malloc=system
```

### 2. Dentro do Menu do Jogo (Vídeo / RTX)
- **Upscaling:**
  - **NVIDIA RTX:** ative **DLSS** em **Qualidade** (ou **Equilibrado** em mapas pesados como Ragnarok/Extinction).
  - **AMD / GTX:** use **FSR** em **Qualidade** ou **Equilibrado**.
- **NVIDIA Reflex:** **Ligado + Boost** (reduz atraso nos comandos).
- **V-Sync:** **Desligado** (evita travadas e input lag).
- **Limite de FPS:** trave em `60`, `75` ou na taxa do seu monitor para manter o frame-time estável.
- **Sombras / Iluminação Global / Reflexos:** **Baixo** ou **Médio**.
- **Texturas:** **Médio** (para 8 GB VRAM) ou **Alto** (12 GB+ VRAM).
- **Interação com Fluidos (Fluid Interaction):** **Desligado** (grande ganho de CPU/GPU perto de água).
- **Foliage / Clutter:** reduza para 30%–50%.

### 3. Painel de Controle NVIDIA
*Gerenciar configurações em 3D* → *Configurações do programa* → selecione **`ArkAscended.exe`**:
- **Modo de gerenciamento de energia:** *Preferência por desempenho máximo*
- **Modo de baixa latência:** *Ligado*
- *(Em Configurações Globais)* **Tamanho do cache de shader:** *10 GB* ou *Ilimitado*

### 4. Comandos rápidos dentro do jogo
Abra o console (`~` ou `'`) e cole um dos perfis do arquivo `Comandos_Console_Rapidos.txt`:
- Mostrar FPS na tela: `stat fps`
- Reativar nuvens e névoa se sentir falta: `r.VolumetricCloud 1 | r.VolumetricFog 1 | r.Fog 1`

---

## Solução: Por que atualizações de 1 MB / 5 MB / 2 GB demoram HORAS na Steam?

O ARK: Survival Ascended usa o sistema **IoStore (`.ucas`/`.pak`)** da Unreal Engine 5, que empacota o jogo inteiro em arquivos compactados gigantes. Mesmo quando uma atualização tem **5 MB**, a Steam precisa **descompactar, aplicar o patch, recompactar e verificar 100–170 GB de arquivos** dentro da pasta `steamapps\downloading`.

### Como acelerar drasticamente:

1. **Adicionar exclusão no Windows Defender (maior ganho — 50% a 80% mais rápido)**
   Durante o patch, o antivírus escaneia em tempo real cada bloco dos 150 GB gravados pela Steam, derrubando a velocidade do SSD.
   - Clique com o botão direito em **`Acelerar_Atualizacoes_Steam.ps1`** → **Executar com o PowerShell** (aceite a permissão de Administrador).
   - O script detecta automaticamente suas bibliotecas da Steam e adiciona exclusões apenas para `steamapps\downloading`, `steamapps\temp` e a pasta do `ARK Survival Ascended`.

2. **Instale o jogo em um SSD NVMe (nunca em HD mecânico ou SSD SATA antigo)**
   - SSDs SATA de entrada sem DRAM (como Kingston A400/UV400) ou HDs mecânicos caem para 15–40 MB/s em gravação contínua, fazendo qualquer patch levar horas.

3. **Mantenha sempre pelo menos 180–200 GB livres no MESMO disco do jogo**
   - Se o disco do ARK tiver menos espaço livre do que o tamanho do jogo, a Steam usa outro disco do seu PC (muitas vezes um HD ou SSD mais lento) como pasta temporária escondida e copia 150 GB ida e volta entre os discos!

4. **Ative o Cache de Gravação do SSD no Windows**
   - Abra o **Gerenciador de Dispositivos** → **Unidades de disco** → duplo clique no seu SSD → aba **Políticas** → confirme que **"Habilitar cache de gravação no dispositivo"** está marcado.

5. **Evite downloads/escritas pesadas em paralelo durante o patch**
   - SSDs NVMe sem DRAM (como Kingston NV2) enchem o cache SLC durante gravações longas; fechar programas pesados ajuda a manter a escrita estável.

6. **Dica para patches gigantes (acima de 20 GB) em internet fibra rápida (300+ Mbps)**
   - Se a Steam travar "Aplicando patch" a 15–20 MB/s por muito tempo em uma atualização enorme, às vezes **desinstalar e baixar o jogo limpo** termina mais rápido do que o reempacotamento da UE5.

---

## Como Desfazer / Restaurar o Original

Execute **`Restaurar_Backup_ARK.bat`** na mesma pasta onde você executou o instalador. Ele remove a proteção de *Somente Leitura* e devolve exatamente o seu `Engine.ini` original.

---

## Licença

Distribuído sob a licença [MIT](LICENSE). Use, adapte e compartilhe livremente.
