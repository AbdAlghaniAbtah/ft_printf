*This activity has been created as part of the 42 curriculum by aabtah.*

# ft_printf

## الوصف
إعادة تنفيذ دالة `printf` في C.  
التحويلات المدعومة: `%c, %s, %p, %d/%i, %u, %x/%X, %%`.  
الهدف: فهم الدوال المتغيرة، تحليل سلسلة التنسيق، واستخدام `write` للإخراج.

## التعليمات
### التجميع والاستخدام
```bash
make         # إنشاء libftprintf.a
gcc main.c libftprintf.a

التنظيف

make clean   # حذف ملفات الـ object
make fclean  # حذف ملفات الـ object والمكتبة
make re      # إعادة التجميع

الخوارزمية

    تمرير واحد على سلسلة التنسيق.

    عند %، معالجة التحويل؛ الأحرف الأخرى تُطبع باستخدام write.

    المعاملات المتغيرة عبر <stdarg.h>.

    الأرقام: القسمة المتكررة؛ %p: NULL → (nil)، وإلا 0x + hex.

المصادر

    man 3 printf

    وثائق مكتبة GNU C، cppreference.com

    تعليمات مشروع 42

استخدام الذكاء الاصطناعي: فقط لتوضيح المفاهيم، مراجعة المنطق، وصياغة README. لم يُستخدم كود مولد بالذكاء الاصطناعي.