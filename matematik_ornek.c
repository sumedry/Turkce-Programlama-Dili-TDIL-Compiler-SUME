#include <stdio.h>
#line 1 "matematik_ornek.tdil"
int main(){
#line 1 "matematik_ornek.tdil"
int urunFiyati = 100;
#line 2 "matematik_ornek.tdil"
int kdvOrani = 20;
#line 3 "matematik_ornek.tdil"
#line 4 "matematik_ornek.tdil"
printf("KDV haric fiyat:\n");
#line 5 "matematik_ornek.tdil"
printf("%d\n", urunFiyati);
#line 6 "matematik_ornek.tdil"
#line 7 "matematik_ornek.tdil"
int kdvTutari = (urunFiyati * kdvOrani) / 100;
#line 8 "matematik_ornek.tdil"
int toplamFiyat = urunFiyati + kdvTutari;
#line 9 "matematik_ornek.tdil"
#line 10 "matematik_ornek.tdil"
printf("KDV dahil fiyat:\n");
#line 11 "matematik_ornek.tdil"
printf("%d\n", toplamFiyat);
#line 12 "matematik_ornek.tdil"
#line 13 "matematik_ornek.tdil"
return 0;}
