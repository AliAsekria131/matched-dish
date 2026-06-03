(deftemplate dish
    (slot id)
    (slot name)
    (slot season)
    (slot type)
    (slot description)
)

(deftemplate preference
    (slot season)
    (slot type)
)

(deftemplate matched-dish
    (slot id)
    (slot name)
    (slot description)
)

(deffacts dishes
    (dish (id 1) (name "سلطة الفواكه الصيفية") (season صيف) (type مقبلات) (description "سلطة منعشة"))
    (dish (id 2) (name "عصير الليمون بالنعناع") (season صيف) (type مقبلات) (description "مشروب منعش"))
    (dish (id 3) (name "كباب مشوي") (season صيف) (type رئيسية) (description "لحم مشوي"))
    (dish (id 4) (name "برغر دجاج مشوي") (season صيف) (type رئيسية)(description "دجاج مشوي"))
    (dish (id 5) (name "شوربة العدس") (season شتاء)(type مقبلات) (description "شوربة دافئة"))
    (dish (id 6) (name "سلطة الخضار ") (season شتاء)(type مقبلات) (description "خضار مشوية"))
    (dish (id 7) (name "يخنة اللحم") (season شتاء) (type رئيسية)(description "يخنة غنية"))
    (dish (id 8) (name "فريكة بالدجاج") (season شتاء) (type رئيسية)(description "فريكة شامية"))
    (dish (id 9) (name "سلطة الربيع") (season ربيع) (type مقبلات)(description "خضار طازجة"))
    (dish (id 10) (name "سمك مشوي") (season ربيع) (type رئيسية)(description "سمك طازج"))
    (dish (id 11) (name "معكرونة البيستو") (season ربيع)(type رئيسية) (description "صلصة ريحان"))
    (dish (id 12) (name "دجاج بالزعتر") (season ربيع)(type رئيسية) (description "دجاج متبل"))
    (dish (id 13) (name "شوربة الفطر") (season خريف)(type مقبلات) (description "شوربة كريمية"))
    (dish (id 14) (name "سلطة التفاح") (season خريف) (type مقبلات)(description "تفاح وجوز"))
    (dish (id 15) (name "مسخن الدجاج") (season خريف) (type رئيسية)(description "دجاج بالزيت"))
    (dish (id 16) (name "قوزي الخروف") (season خريف)(type رئيسية) (description "لحم بالأرز"))
)

(deffacts match-dishes-result

)

(defrule match-dishes
    (preference (season ?s) (type ?t))
    (dish (id ?id) (name ?n) (type ?t) (description ?dsc) (season ?s))
    =>
    (assert (matched-dish (id ?id) (name ?n) (description ?dsc)))
)