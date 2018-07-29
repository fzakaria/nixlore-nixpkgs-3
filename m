From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: 0.0.8 -> 0.0.10
Date: Sun, 29 Jul 2018 19:27:46 +0000
Message-ID: <44023.c408699910@nixpkgs.nixlore.dev>
In-Reply-To: <44023@nixpkgs.nixlore.dev>
References: <44023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44023#issuecomment-408699910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44023&attempt_id=d01f9245-5526-400f-9945-f008b98bbaab)

Attempted: pyre

Partial log (click to expand)
```
findlib: [WARNING] Interface main.cmi occurs in several directories: ., /nix/store/lc2fbm24b0vknlg1k72v5g4hkc239769-ocaml-4.06.1/lib/ocaml/compiler-libs
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9gkh6yavms6r8ywm4zd1a44y9zyiws22-pyre-0.0.10
shrinking /nix/store/9gkh6yavms6r8ywm4zd1a44y9zyiws22-pyre-0.0.10/bin/pyre.bin
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9gkh6yavms6r8ywm4zd1a44y9zyiws22-pyre-0.0.10/bin
patching script interpreter paths in /nix/store/9gkh6yavms6r8ywm4zd1a44y9zyiws22-pyre-0.0.10
checking for references to /build in /nix/store/9gkh6yavms6r8ywm4zd1a44y9zyiws22-pyre-0.0.10...
/nix/store/9gkh6yavms6r8ywm4zd1a44y9zyiws22-pyre-0.0.10
```
