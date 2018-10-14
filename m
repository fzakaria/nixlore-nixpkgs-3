From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.31.4 -> 1.2.32
Date: Sun, 14 Oct 2018 02:43:39 +0000
Message-ID: <48365.c429591687@nixpkgs.nixlore.dev>
In-Reply-To: <48365@nixpkgs.nixlore.dev>
References: <48365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48365#issuecomment-429591687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48365&attempt_id=67954133-91d4-48e7-a324-2e7b60fdbdb6)

Attempted: remmina

Partial log (click to expand)
```
/nix/store/bzwqhwhkz7ad6kfbxy2fy2nk33yqp0da-remmina-1.2.32/share/remmina/external_tools/remmina_ping.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/bzwqhwhkz7ad6kfbxy2fy2nk33yqp0da-remmina-1.2.32/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/bzwqhwhkz7ad6kfbxy2fy2nk33yqp0da-remmina-1.2.32/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/bzwqhwhkz7ad6kfbxy2fy2nk33yqp0da-remmina-1.2.32/share/remmina/external_tools/remmina_filezilla_sftp.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/bzwqhwhkz7ad6kfbxy2fy2nk33yqp0da-remmina-1.2.32/share/remmina/external_tools/functions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/bzwqhwhkz7ad6kfbxy2fy2nk33yqp0da-remmina-1.2.32/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bzwqhwhkz7ad6kfbxy2fy2nk33yqp0da-remmina-1.2.32...
Wrapping program /nix/store/bzwqhwhkz7ad6kfbxy2fy2nk33yqp0da-remmina-1.2.32/bin/remmina-gnome
Wrapping program /nix/store/bzwqhwhkz7ad6kfbxy2fy2nk33yqp0da-remmina-1.2.32/bin/gnome-session-remmina
Wrapping program /nix/store/bzwqhwhkz7ad6kfbxy2fy2nk33yqp0da-remmina-1.2.32/bin/remmina
```
