From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python interpreter updates
Date: Thu, 02 Aug 2018 14:37:09 +0000
Message-ID: <44357.c409949292@nixpkgs.nixlore.dev>
In-Reply-To: <44357@nixpkgs.nixlore.dev>
References: <44357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44357#issuecomment-409949292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44357&attempt_id=63cfd560-0216-4d08-a4f1-88126156ab16)

Attempted: python34, python35

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m1pvaz4dn6kyd9l2yjjnsx1kxhsq0612-python3-3.5.6/lib  /nix/store/m1pvaz4dn6kyd9l2yjjnsx1kxhsq0612-python3-3.5.6/bin
patching script interpreter paths in /nix/store/m1pvaz4dn6kyd9l2yjjnsx1kxhsq0612-python3-3.5.6
/nix/store/m1pvaz4dn6kyd9l2yjjnsx1kxhsq0612-python3-3.5.6/lib/python3.5/plat-linux/regen: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/m1pvaz4dn6kyd9l2yjjnsx1kxhsq0612-python3-3.5.6/lib/python3.5/config-3.5m/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/m1pvaz4dn6kyd9l2yjjnsx1kxhsq0612-python3-3.5.6/lib/python3.5/config-3.5m/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/m1pvaz4dn6kyd9l2yjjnsx1kxhsq0612-python3-3.5.6/lib/python3.5/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/m1pvaz4dn6kyd9l2yjjnsx1kxhsq0612-python3-3.5.6/bin/python3.5m-config: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/m1pvaz4dn6kyd9l2yjjnsx1kxhsq0612-python3-3.5.6...
wrong ELF type
```
