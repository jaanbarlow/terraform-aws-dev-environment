cat << EOF >> ~/.ssh/config
Host dev-node
    HostName ${host}
    User ${user}
    IdentityFile ${identity_file}

EOF
