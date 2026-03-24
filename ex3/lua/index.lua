local js = require("js")
local window = js.global
local document = window.document

-- js.call이 없는 이슈로 제미나이로 어케 받는지 알아왓습니다
local jsCall = js.global.Function.prototype.call


local function getElement(id)
    return jsCall(document.getElementById, document, id)
end


local inputVal = getElement("email-input")
local btn = getElement("submit-btn")


local function sleep(ms)
    local co = coroutine.running()
    jsCall(window.setTimeout, window, function()
        coroutine.resume(co)
    end, ms)
    coroutine.yield()
end


if btn then
    jsCall(btn.addEventListener, btn, "click", function()
        coroutine.wrap(function()
            local email = inputVal.value
            
            if email and email:match("%S+@%S+%.%S+") then
                jsCall(window.alert, window, "확인된 이메일: " .. email)
            else
                jsCall(window.alert, window, "이메일 형식이 잘못되었습니다.")
            end
        end)()
    end)
else
    print("Error: 버튼을 찾을 수 없습니다.")
end