local js = require("js")
local window = js.global
local jsCall = js.global.Function.prototype.call


local function sleep(ms)
    local co = coroutine.running()

    jsCall(window.setTimeout, window, function() 
        coroutine.resume(co) 
    end, ms)
    coroutine.yield() 
end


coroutine.wrap(function()
    local hamster = { name = "Rungi", level = 2, hp = 100, int = 90 }
    local skills = { [1] = "HambugiHamster", [2] = "RatDance", [3] = "Hamspin" }

    while true do
        local action = jsCall(window.prompt, window, 
            "현재 HP: " .. hamster.hp .. " | LV: " .. hamster.level .. 
            "\n행동을 선택하세요: 1:먹기, 2:잠자기, 3:탐험, 4:코딩, Q:종료")

        if action == "Q" or action == "q" or action == nil then
            break
        end

        if action == "1" then
            jsCall(window.alert, window, "룽지가 요리 중입니다... (1.5초 소요)")
            sleep(1500)
            hamster.hp = hamster.hp + 10
            jsCall(window.alert, window, "냠냠! HP가 10 증가했습니다. 현재 HP: " .. hamster.hp)

        elseif action == "2" then
            jsCall(window.alert, window, "룽지가 잠에 빠져듭니다... (2초 소요)")
            sleep(2000) 
            hamster.hp = hamster.hp + 20
            jsCall(window.alert, window, "개운하게 일어났습니다! HP: " .. hamster.hp)

        elseif action == "3" then
            jsCall(window.alert, window, "탐험을 시작합니다... (1초 대기)")
            sleep(1000)
            
            local action2 = jsCall(window.prompt, window, "괴물쥐 등장! 1:도망, 2:공격, 3:스킬")
            
            if action2 == "1" then
                jsCall(window.alert, window, "열심히 도망치는 중...")
                sleep(800)
                hamster.hp = hamster.hp - 25
                jsCall(window.alert, window, "도망 성공! 하지만 지쳤습니다. HP: " .. hamster.hp)
            elseif action2 == "2" then
                jsCall(window.alert, window, "투닥투닥! (전투 중...)")
                sleep(1200)
                hamster.level = hamster.level + 10
                jsCall(window.alert, window, "승리! 레벨이 올랐습니다.")
            elseif action2 == "3" then
                local sIdx = jsCall(window.prompt, window, "스킬 번호: 1:Hambugi, 2:Dance, 3:Spin")
                local skill = skills[tonumber(sIdx)] or "몸통박치기"
                jsCall(window.alert, window, "필살기 " .. skill .. " 시전!!")
                sleep(1500)
                hamster.level = hamster.level + 20
                jsCall(window.alert, window, "괴물쥐를 소멸시켰습니다! 현재 LV: " .. hamster.level)
            end

        elseif action == "4" then
            jsCall(window.alert, window, "룽지가 코딩에 집중합니다...Lua 배우는 중... (지능 상승 중)")
            sleep(1000)
            hamster.int = hamster.int + 30
            jsCall(window.alert, window, "풀스택 햄스터가 되어갑니다! 지능: " .. hamster.int)

        else
            jsCall(window.alert, window, "잘못된 입력입니다.")
        end

        if hamster.hp <= 0 then
            jsCall(window.alert, window, "룽지가 쓰러졌습니다... 게임 오버!")
            break
        end
    end
end)()