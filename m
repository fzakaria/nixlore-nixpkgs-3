From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: 1.7.1 -> 1.7.2
Date: Fri, 15 Jun 2018 00:59:49 +0000
Message-ID: <42049.c397482510@nixpkgs.nixlore.dev>
In-Reply-To: <42049@nixpkgs.nixlore.dev>
References: <42049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42049#issuecomment-397482510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42049&attempt_id=5d588b99-61fb-46d3-84aa-821ced2be09f)

Attempted: pass

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vby7aqc8ryaigx79wgaw5f078gb6ddwy-password-store-1.7.2
gzipping man pages under /nix/store/vby7aqc8ryaigx79wgaw5f078gb6ddwy-password-store-1.7.2/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vby7aqc8ryaigx79wgaw5f078gb6ddwy-password-store-1.7.2/lib  /nix/store/vby7aqc8ryaigx79wgaw5f078gb6ddwy-password-store-1.7.2/bin
patching script interpreter paths in /nix/store/vby7aqc8ryaigx79wgaw5f078gb6ddwy-password-store-1.7.2
/nix/store/vby7aqc8ryaigx79wgaw5f078gb6ddwy-password-store-1.7.2/bin/pass: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/vby7aqc8ryaigx79wgaw5f078gb6ddwy-password-store-1.7.2/bin/passmenu: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/vby7aqc8ryaigx79wgaw5f078gb6ddwy-password-store-1.7.2...
/nix/store/vby7aqc8ryaigx79wgaw5f078gb6ddwy-password-store-1.7.2
```
