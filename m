From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: 2.26.1 -> 2.28.1
Date: Wed, 14 Mar 2018 06:45:16 +0000
Message-ID: <36960.c372920896@nixpkgs.nixlore.dev>
In-Reply-To: <36960@nixpkgs.nixlore.dev>
References: <36960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36960#issuecomment-372920896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36960&attempt_id=10761c11-2e8c-4d7f-9b95-b89892a5e521)

Attempted: atk

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/007bvsqa0bpk6jhz5ff2xbvws01h6mx9-atk-2.28.1/lib
patching script interpreter paths in /nix/store/007bvsqa0bpk6jhz5ff2xbvws01h6mx9-atk-2.28.1
checking for references to /build in /nix/store/007bvsqa0bpk6jhz5ff2xbvws01h6mx9-atk-2.28.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/9zab5622fn5ljfl90sf6nz3k6d22vlgg-atk-2.28.1-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9zab5622fn5ljfl90sf6nz3k6d22vlgg-atk-2.28.1-dev/lib
patching script interpreter paths in /nix/store/9zab5622fn5ljfl90sf6nz3k6d22vlgg-atk-2.28.1-dev
checking for references to /build in /nix/store/9zab5622fn5ljfl90sf6nz3k6d22vlgg-atk-2.28.1-dev...
/nix/store/007bvsqa0bpk6jhz5ff2xbvws01h6mx9-atk-2.28.1
```
