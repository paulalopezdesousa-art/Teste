-- DIAMOND STORE | Diagnostico de habilidades
-- Somente leitura da interface; nao chama remotes nem realiza giros.
local player = game:GetService("Players").LocalPlayer
local gui = player:WaitForChild("PlayerGui")
local linhas = {
    "DIAMOND STORE | DIAGNOSTICO DE HABILIDADES",
    "Leitura da interface. Nenhum giro realizado.",
}

local function registrar(texto)
    table.insert(linhas, texto)
end

local function visivel(objeto)
    local atual = objeto
    while atual and atual ~= gui do
        if atual:IsA("GuiObject") and not atual.Visible then
            return false
        end
        if atual:IsA("ScreenGui") and not atual.Enabled then
            return false
        end
        atual = atual.Parent
    end
    return true
end

local raizes = {}
local selecionadas = {}

for _, objeto in ipairs(gui:GetDescendants()) do
    local nome = objeto.Name:lower()
    if nome == "abilities" or nome == "ability" or nome == "habilidades" then
        table.insert(raizes, objeto)
        selecionadas[objeto] = true
    end
end

local total = 0
for _, raiz in ipairs(raizes) do
    local pai = raiz.Parent
    local repetida = false
    while pai and pai ~= gui do
        if selecionadas[pai] then
            repetida = true
            break
        end
        pai = pai.Parent
    end
    if not repetida then
        registrar("\nRAIZ: " .. raiz:GetFullName())
        for _, objeto in ipairs(raiz:GetDescendants()) do
            local temTexto = objeto:IsA("TextLabel") or objeto:IsA("TextButton")
            if temTexto and objeto.Text ~= "" then
                total = total + 1
                local estado = visivel(objeto) and "[visivel] " or "[oculto] "
                local texto = objeto.Text:gsub("\r", " "):gsub("\n", " ")
                registrar(estado .. objeto:GetFullName() .. " | texto=" .. texto)
            end
        end
    end
end

if #raizes == 0 then
    registrar("\nTela de habilidades nao encontrada. Abra Habilidades no jogo e execute novamente.")
end
registrar("\nTotal de textos encontrados: " .. total)
local relatorio = table.concat(linhas, "\n")
print(relatorio)
if type(setclipboard) == "function" then
    local ok = pcall(setclipboard, relatorio)
    print(ok and "Relatorio copiado! Cole na conversa." or "Nao consegui copiar. Veja o console.")
else
    print("Copie o relatorio pelo console do executor.")
end
