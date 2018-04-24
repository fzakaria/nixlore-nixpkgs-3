From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexectools: 2.0.16 -> 2.0.17
Date: Tue, 24 Apr 2018 20:04:27 +0000
Message-ID: <39430.c384061845@nixpkgs.nixlore.dev>
In-Reply-To: <39430@nixpkgs.nixlore.dev>
References: <39430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39430#issuecomment-384061845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39430&attempt_id=fc365f1d-4326-41cb-91dd-b2876555e1ec)

Attempted: kexectools

Partial log (click to expand)
```
/nix/store/fs7vc5d6vw26v0502smh2dhg6390d1za-kexec-tools-2.0.17
shrinking /nix/store/fs7vc5d6vw26v0502smh2dhg6390d1za-kexec-tools-2.0.17/lib/kexec-tools/kexec_test
cannot find section .dynamic
gzipping man pages under /nix/store/fs7vc5d6vw26v0502smh2dhg6390d1za-kexec-tools-2.0.17/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fs7vc5d6vw26v0502smh2dhg6390d1za-kexec-tools-2.0.17/lib  /nix/store/fs7vc5d6vw26v0502smh2dhg6390d1za-kexec-tools-2.0.17/sbin
patching script interpreter paths in /nix/store/fs7vc5d6vw26v0502smh2dhg6390d1za-kexec-tools-2.0.17
checking for references to /build in /nix/store/fs7vc5d6vw26v0502smh2dhg6390d1za-kexec-tools-2.0.17...
cannot find section .dynamic
moving /nix/store/fs7vc5d6vw26v0502smh2dhg6390d1za-kexec-tools-2.0.17/sbin/* to /nix/store/fs7vc5d6vw26v0502smh2dhg6390d1za-kexec-tools-2.0.17/bin
```
