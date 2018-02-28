From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcapfix: 1.1.0 -> 1.1.1
Date: Wed, 28 Feb 2018 03:04:40 +0000
Message-ID: <35954.c369106000@nixpkgs.nixlore.dev>
In-Reply-To: <35954@nixpkgs.nixlore.dev>
References: <35954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35954#issuecomment-369106000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35954&attempt_id=fb59bd9a-4fdc-49ed-a7fb-59c61006d59c)

Partial log (click to expand)
```
install -pDm644 pcapfix.1 /nix/store/bri5ks0ab6lf6plcklwlqanf271w0rlw-pcapfix-1.1.1/share/man/man1/pcapfix.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bri5ks0ab6lf6plcklwlqanf271w0rlw-pcapfix-1.1.1
shrinking /nix/store/bri5ks0ab6lf6plcklwlqanf271w0rlw-pcapfix-1.1.1/bin/pcapfix
gzipping man pages under /nix/store/bri5ks0ab6lf6plcklwlqanf271w0rlw-pcapfix-1.1.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bri5ks0ab6lf6plcklwlqanf271w0rlw-pcapfix-1.1.1/bin 
patching script interpreter paths in /nix/store/bri5ks0ab6lf6plcklwlqanf271w0rlw-pcapfix-1.1.1
checking for references to /tmp/nix-build-pcapfix-1.1.1.drv-0 in /nix/store/bri5ks0ab6lf6plcklwlqanf271w0rlw-pcapfix-1.1.1...
/nix/store/bri5ks0ab6lf6plcklwlqanf271w0rlw-pcapfix-1.1.1
```
