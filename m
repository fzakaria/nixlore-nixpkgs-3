From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginac: 1.7.2 -> 1.7.4
Date: Thu, 08 Mar 2018 16:56:20 +0000
Message-ID: <36537.c371550190@nixpkgs.nixlore.dev>
In-Reply-To: <36537@nixpkgs.nixlore.dev>
References: <36537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36537#issuecomment-371550190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36537&attempt_id=e97ccd6d-d0b7-4457-a26e-0f0d445926f5)

Partial log (click to expand)
```
shrinking /nix/store/36kx0mbdfnf20mfrcicwgplcz0sibvpk-ginac-1.7.4/lib/libginac.so.6.2.0
shrinking /nix/store/36kx0mbdfnf20mfrcicwgplcz0sibvpk-ginac-1.7.4/bin/ginsh
shrinking /nix/store/36kx0mbdfnf20mfrcicwgplcz0sibvpk-ginac-1.7.4/bin/viewgar
gzipping man pages under /nix/store/36kx0mbdfnf20mfrcicwgplcz0sibvpk-ginac-1.7.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/36kx0mbdfnf20mfrcicwgplcz0sibvpk-ginac-1.7.4/lib  /nix/store/36kx0mbdfnf20mfrcicwgplcz0sibvpk-ginac-1.7.4/libexec  /nix/store/36kx0mbdfnf20mfrcicwgplcz0sibvpk-ginac-1.7.4/bin 
patching script interpreter paths in /nix/store/36kx0mbdfnf20mfrcicwgplcz0sibvpk-ginac-1.7.4
/nix/store/36kx0mbdfnf20mfrcicwgplcz0sibvpk-ginac-1.7.4/libexec/ginac-excompiler: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-ginac-1.7.4.drv-0 in /nix/store/36kx0mbdfnf20mfrcicwgplcz0sibvpk-ginac-1.7.4...
/nix/store/36kx0mbdfnf20mfrcicwgplcz0sibvpk-ginac-1.7.4
```
