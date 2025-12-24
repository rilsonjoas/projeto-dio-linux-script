#!/bin/bash

echo "Criando diretórios..."

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

echo "Criando grupos..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Criando usuários nos grupos, com suas pastas e com shell..."

SENHA_PADRAO=$(openssl passwd -6 "123456")

for user in carlos maria joao; do
    useradd $user -m -s /bin/bash -G GRP_ADM -p $SENHA_PADRAO
done

for user in debora sebastiana roberto; do
    useradd $user -m -s /bin/bash -G GRP_VEN -p $SENHA_PADRAO
done

for user in josefina amanda rogerio; do
    useradd $user -m -s /bin/bash -G GRP_SEC -p $SENHA_PADRAO
done

echo "Colocando o root como dono das pastas..."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec
chown root:root /publico 

echo "Gerenciando permissões das pastas..."

chmod 777 /publico
chmod 770 /adm
chmod 770 /ven
chmod 770 /sec

echo "Finalizado!"
