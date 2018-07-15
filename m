From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipmenu: init at 5.4.0
Date: Sun, 15 Jul 2018 19:38:06 +0000
Message-ID: <43494.c405113025@nixpkgs.nixlore.dev>
In-Reply-To: <43494@nixpkgs.nixlore.dev>
References: <43494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43494#issuecomment-405113025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43494&attempt_id=ab852c1c-ad38-4c39-b312-47d7eee3bf72)

Attempted: clipmenu

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mf4p5lx7yj39m20xbiy965bnawkdm461-clipmenu-5.4.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mf4p5lx7yj39m20xbiy965bnawkdm461-clipmenu-5.4.0/bin 
patching script interpreter paths in /nix/store/mf4p5lx7yj39m20xbiy965bnawkdm461-clipmenu-5.4.0
/nix/store/mf4p5lx7yj39m20xbiy965bnawkdm461-clipmenu-5.4.0/bin/.clipmenud-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/mf4p5lx7yj39m20xbiy965bnawkdm461-clipmenu-5.4.0/bin/.clipmenu-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/mf4p5lx7yj39m20xbiy965bnawkdm461-clipmenu-5.4.0/bin/.clipdel-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /tmp/nix-build-clipmenu-5.4.0.drv-0 in /nix/store/mf4p5lx7yj39m20xbiy965bnawkdm461-clipmenu-5.4.0...
/nix/store/mf4p5lx7yj39m20xbiy965bnawkdm461-clipmenu-5.4.0
```
