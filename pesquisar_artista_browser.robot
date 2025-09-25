*** Settings ***
Library    Browser

*** Variables ***
${URL}           https://www.youtube.com
${ARTISTA}       Artic Monkeys
${SCREENSHOT}    resultado_pesquisa.png

*** Test Cases ***
Pesquisar Artista No Youtube E Tirar Screenshot
    New Browser    chromium    headless=false
    New Context
    New Page    ${URL}

    # Aguarda a barra de busca
    Wait For Elements State    input[name="search_query"]    visible    timeout=10s

    # Preenche o nome do artista
    Fill Text    input[name="search_query"]    ${ARTISTA}

    # Pressiona ENTER para pesquisar
    Press Keys    input[name="search_query"]    Enter

    # Aguarda os resultados da pesquisa (primeiro vídeo)
    Wait For Elements State    ytd-video-renderer    visible    timeout=10s

    # Espera extra para garantir carregamento
    Sleep    2s

    # Tira um screenshot da página de resultados
    Take Screenshot    path=${SCREENSHOT}

    Close Browser
