From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqrencode: 3.4.4 -> 4.0.0
Date: Tue, 27 Feb 2018 13:27:35 +0000
Message-ID: <35800.c368872642@nixpkgs.nixlore.dev>
In-Reply-To: <35800@nixpkgs.nixlore.dev>
References: <35800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35800#issuecomment-368872642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35800&attempt_id=00004b7f-139a-4611-94d5-eab9fe6583dc)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cxavd1jqmcsfdgx9g58qjp63b59wx3s6-toxic-0.7.2
shrinking /nix/store/cxavd1jqmcsfdgx9g58qjp63b59wx3s6-toxic-0.7.2/bin/toxic
gzipping man pages under /nix/store/cxavd1jqmcsfdgx9g58qjp63b59wx3s6-toxic-0.7.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cxavd1jqmcsfdgx9g58qjp63b59wx3s6-toxic-0.7.2/bin 
patching script interpreter paths in /nix/store/cxavd1jqmcsfdgx9g58qjp63b59wx3s6-toxic-0.7.2
checking for references to /tmp/nix-build-toxic-0.7.2.drv-0 in /nix/store/cxavd1jqmcsfdgx9g58qjp63b59wx3s6-toxic-0.7.2...
error: build of ‘/nix/store/g3jf15111ybhfp85kyxa1g11jpqiwvz6-namecoin-nc0.13.0rc1.drv’ failed
```
