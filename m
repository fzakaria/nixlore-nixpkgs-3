From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Crystal: 0.24.2 -> 0.25.0
Date: Mon, 11 Jun 2018 11:12:36 +0000
Message-ID: <41834.c396207737@nixpkgs.nixlore.dev>
In-Reply-To: <41834@nixpkgs.nixlore.dev>
References: <41834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41834#issuecomment-396207737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41834&attempt_id=793613a8-4e0e-4f99-8844-702d2150ba58)

Attempted: crystal

Partial log (click to expand)
```
ar -rcs src/ext/libcrystal.a src/ext/sigfault.o
./bin/crystal build --no-debug --release  -o .build/crystal src/compiler/crystal.cr -D without_openssl -D without_zlib
Using /nix/store/bvrz6gfvmgb620knx2d9nr8kvz4l21i7-llvm-5.0.2/bin/llvm-config [version=5.0.2]
./bin/crystal docs -b https://crystal-lang.org/api/latest src/docs_main.cr
Using compiled compiler at `.build/crystal'
installing
post-installation fixup
gzipping man pages under /nix/store/wjqg8sdcikrymh35rv4dxqadxmlbdcsk-crystal-0.25.0/share/man/
patching script interpreter paths in /nix/store/wjqg8sdcikrymh35rv4dxqadxmlbdcsk-crystal-0.25.0
/nix/store/wjqg8sdcikrymh35rv4dxqadxmlbdcsk-crystal-0.25.0
```
