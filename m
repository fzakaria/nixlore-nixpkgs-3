From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ts: 0.7.6 -> 1.0
Date: Wed, 28 Feb 2018 17:53:44 +0000
Message-ID: <36068.c369324772@nixpkgs.nixlore.dev>
In-Reply-To: <36068@nixpkgs.nixlore.dev>
References: <36068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36068#issuecomment-369324772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36068&attempt_id=e4192d7c-cd30-4328-8e2d-90e8434972fc)

Partial log (click to expand)
```
install -c -m 644 ts.1 /nix/store/0bc5liph0ikgxcid0wxly4113q4lqczr-ts-1.0/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0bc5liph0ikgxcid0wxly4113q4lqczr-ts-1.0
shrinking /nix/store/0bc5liph0ikgxcid0wxly4113q4lqczr-ts-1.0/bin/ts
gzipping man pages under /nix/store/0bc5liph0ikgxcid0wxly4113q4lqczr-ts-1.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0bc5liph0ikgxcid0wxly4113q4lqczr-ts-1.0/bin
patching script interpreter paths in /nix/store/0bc5liph0ikgxcid0wxly4113q4lqczr-ts-1.0
checking for references to /build in /nix/store/0bc5liph0ikgxcid0wxly4113q4lqczr-ts-1.0...
/nix/store/0bc5liph0ikgxcid0wxly4113q4lqczr-ts-1.0
```
