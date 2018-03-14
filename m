From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.3 -> 3.5
Date: Wed, 14 Mar 2018 17:34:16 +0000
Message-ID: <36996.c373109459@nixpkgs.nixlore.dev>
In-Reply-To: <36996@nixpkgs.nixlore.dev>
References: <36996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36996#issuecomment-373109459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36996&attempt_id=5d6f827d-91d1-42a9-a24e-3b812f033858)

Attempted: googler

Partial log (click to expand)
```
install -m644 googler.1.gz /nix/store/ffynhj45jpm2ql8ylzdigril9i2jvf7p-googler-3.5/share/man/man1
install -m644 README.md /nix/store/ffynhj45jpm2ql8ylzdigril9i2jvf7p-googler-3.5/share/doc/googler
rm -f googler.1.gz
post-installation fixup
gzipping man pages under /nix/store/ffynhj45jpm2ql8ylzdigril9i2jvf7p-googler-3.5/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ffynhj45jpm2ql8ylzdigril9i2jvf7p-googler-3.5/bin
patching script interpreter paths in /nix/store/ffynhj45jpm2ql8ylzdigril9i2jvf7p-googler-3.5
/nix/store/ffynhj45jpm2ql8ylzdigril9i2jvf7p-googler-3.5/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/lvyjha5gq7a0dllynjj9i21fk88kvs88-python3-3.6.4/bin/python3"
/nix/store/ffynhj45jpm2ql8ylzdigril9i2jvf7p-googler-3.5
```
