From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptoverif: 1.22 -> 1.28
Date: Mon, 26 Feb 2018 02:33:29 +0000
Message-ID: <35596.c368373276@nixpkgs.nixlore.dev>
In-Reply-To: <35596@nixpkgs.nixlore.dev>
References: <35596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35596#issuecomment-368373276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35596&attempt_id=a4c8069d-e77b-4497-ad34-3a3a5fd0293d)

Partial log (click to expand)
```
Use String.uppercase_ascii instead.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p13fvkr38qrak3ng6lpmj4z1palhr2in-cryptoverif-1.28
shrinking /nix/store/p13fvkr38qrak3ng6lpmj4z1palhr2in-cryptoverif-1.28/bin/cryptoverif
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p13fvkr38qrak3ng6lpmj4z1palhr2in-cryptoverif-1.28/libexec  /nix/store/p13fvkr38qrak3ng6lpmj4z1palhr2in-cryptoverif-1.28/bin 
patching script interpreter paths in /nix/store/p13fvkr38qrak3ng6lpmj4z1palhr2in-cryptoverif-1.28
checking for references to /tmp/nix-build-cryptoverif-1.28.drv-0 in /nix/store/p13fvkr38qrak3ng6lpmj4z1palhr2in-cryptoverif-1.28...
/nix/store/p13fvkr38qrak3ng6lpmj4z1palhr2in-cryptoverif-1.28
```
