using PhysicalConstants, Unitful, UnitfulAtomic

function au_SI(; I=-1, lambda=-1, width_para=-1)
    au_paras = Dict()
    
    alpha = PhysicalConstants.CODATA2018.α
    
    if I != -1
        au_paras["E0"] = sqrt(8pi*alpha * austrip(I))
    end

    if lambda != -1
        au_paras["T"] = alpha * austrip(lambda)
        au_paras["omega"] = 2pi/au_paras["T"]
        if I!= -1
            au_paras["A0"] = au_paras["E0"]/au_paras["omega"]
        end
    end

    if width_para != -1
        if typeof(width_para) in [Int, Float64]
            au_paras["t_laser"] = width_para * au_paras["T"]
        else
            au_paras["t_laser"] = austrip(width_para/(1-2*asin(0.5^(1/4))/pi))
        end
    end

    return au_paras

end

println(au_SI(I=100u"TW/cm^2", lambda=800u"nm", width_para=10))
println(au_SI(I=100u"TW/cm^2", lambda=800u"nm", width_para=6u"fs"))
println(au_SI(I=100u"TW/cm^2", lambda=800u"nm"))
