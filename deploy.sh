USER=jonsson
HOST=kvmsrv01.srv.linuxburken.se
DIR=/storage/nfs-k8n/photos.jonsson.io   # the directory where your web site files should go

hugo && rsync -avz --delete --rsh='ssh' public/ ${USER}@${HOST}:/${DIR}

exit 0
