From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.31.4 -> 1.2.32
Date: Sun, 14 Oct 2018 02:25:42 +0000
Message-ID: <48365.c429590926@nixpkgs.nixlore.dev>
In-Reply-To: <48365@nixpkgs.nixlore.dev>
References: <48365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48365#issuecomment-429590926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48365&attempt_id=403839e0-bb2c-422a-8a06-7f6499d9734c)

Attempted: remmina

Partial log (click to expand)
```
/nix/store/ckv6frjzrlrn5fkn3vkk0bdiz9rvm4ny-remmina-1.2.32/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ckv6frjzrlrn5fkn3vkk0bdiz9rvm4ny-remmina-1.2.32/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ckv6frjzrlrn5fkn3vkk0bdiz9rvm4ny-remmina-1.2.32/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ckv6frjzrlrn5fkn3vkk0bdiz9rvm4ny-remmina-1.2.32/bin/remmina-gnome: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ckv6frjzrlrn5fkn3vkk0bdiz9rvm4ny-remmina-1.2.32/bin/gnome-session-remmina: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ckv6frjzrlrn5fkn3vkk0bdiz9rvm4ny-remmina-1.2.32...
Wrapping program /nix/store/ckv6frjzrlrn5fkn3vkk0bdiz9rvm4ny-remmina-1.2.32/bin/remmina-gnome
Wrapping program /nix/store/ckv6frjzrlrn5fkn3vkk0bdiz9rvm4ny-remmina-1.2.32/bin/remmina
Wrapping program /nix/store/ckv6frjzrlrn5fkn3vkk0bdiz9rvm4ny-remmina-1.2.32/bin/gnome-session-remmina
/nix/store/ckv6frjzrlrn5fkn3vkk0bdiz9rvm4ny-remmina-1.2.32
```
