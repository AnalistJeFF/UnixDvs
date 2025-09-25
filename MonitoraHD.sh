#/bin/bash
######
########Daniel Padovani - 14 set 2010
######
#A Linha abaixo limpa o arquivo antes de utilizado
touch /dev/null > /tmp/usohd.txt
#A linha abaixo pega o tamanho da partiçao em percentual 
#altere onde esta escrito /SUAPARTICAO para a partição que deseja monitorar
#exemplo /home  ou /var ou simplismente o /
USO=`df -h /SUAPARTICAO | tail -1 | awk '{print $5}'| sed "s/%//g"`
#
#Abaixo aonde esta escrito 80 altere para o percentual que deseja que o alerta seja acionado
#enviado a notificacao atraves do email que o seu HD ultrapassou o persentual.
if [ "$USO" -gt "80" ]; then
#altere onde esta escrito /SUAPARTICAO para a partição que deseja monitorar
echo "Particao /logs esta com "$USO"% de uso! Favor verificar!" >> /tmp/usohd.txt
#else touch /tmp/usohd.txt
fi
#echo `cat /tmp/usohd.txt`
#####Ve se o arquivo ta vazio
if [ ! -s /tmp/usohd.txt ] ;then
echo "Arquivo esta vazio!"
else
#altere a linha abaixo aonde esta escrito seu@email.com.br pelo seu email correto
cat /tmp/usohd.txt | mail -s '[Utilizacao do HD db-master-a]' seu@email.com.br
fi
