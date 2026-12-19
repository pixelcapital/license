--[[
========================================================================
  ENCODER WHITELIST UID
  Jalankan file ini dengan Lua interpreter biasa (lua5.1, lua5.3, dll)
  di komputer kamu sendiri -- BUKAN di dalam game/executor.

  Cara pakai:
    1. Isi KEY di bawah (harus SAMA PERSIS dengan LICENSE_KEY
       di script program utama).
    2. Isi daftar UID di bagian UID_LIST.
    3. Jalankan:  lua encode_whitelist.lua
    4. Hasil output (satu baris teks acak) di-copy,
       lalu dimasukkan ke isi file "uid_whitelist.txt"
       yang kamu upload ke GitHub (raw link).
========================================================================
]]

local KEY = "Aokwdbug22" -- HARUS sama persis dengan LICENSE_KEY di script utama

local UID_LIST = {
    123456,
    -- tambahkan UID lain di sini, pisahkan dengan koma
}

-- ---------------------------------------------------------------------
-- Base64 encode standar
-- ---------------------------------------------------------------------
local function base64Encode(data)
    local b = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local out = {}
    local len = #data
    local i = 1
    while i <= len do
        local b1 = string.byte(data, i)
        local b2 = string.byte(data, i + 1)
        local b3 = string.byte(data, i + 2)

        local n = b1 * 65536 + (b2 or 0) * 256 + (b3 or 0)

        local c1 = math.floor(n / 262144) % 64
        local c2 = math.floor(n / 4096) % 64
        local c3 = math.floor(n / 64) % 64
        local c4 = n % 64

        out[#out + 1] = b:sub(c1 + 1, c1 + 1)
        out[#out + 1] = b:sub(c2 + 1, c2 + 1)
        out[#out + 1] = b2 and b:sub(c3 + 1, c3 + 1) or "="
        out[#out + 1] = b3 and b:sub(c4 + 1, c4 + 1) or "="

        i = i + 3
    end
    return table.concat(out)
end

-- ---------------------------------------------------------------------
-- XOR manual (sama persis dengan yang dipakai di script utama)
-- ---------------------------------------------------------------------
local function byteXor(a, b)
    local result, bitVal = 0, 1
    while a > 0 or b > 0 do
        local abit, bbit = a % 2, b % 2
        if abit ~= bbit then result = result + bitVal end
        a = (a - abit) / 2
        b = (b - bbit) / 2
        bitVal = bitVal * 2
    end
    return result
end

local function xorEncrypt(data, key)
    local out = {}
    local keyLen = #key
    for i = 1, #data do
        local k = string.byte(key, ((i - 1) % keyLen) + 1)
        out[i] = string.char(byteXor(string.byte(data, i), k))
    end
    return table.concat(out)
end

-- ---------------------------------------------------------------------
-- Proses: UID_LIST -> teks "123456 789012 445566" -> xor -> base64
-- ---------------------------------------------------------------------
local plain = table.concat(UID_LIST, "\n")
local encrypted = xorEncrypt(plain, KEY)
local encoded = base64Encode(encrypted)

print("=== Isi untuk uid_whitelist.txt (copy semua baris di bawah ini) ===")
print(encoded)
