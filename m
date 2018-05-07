From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iml: use openblas instead of atlas
Date: Mon, 07 May 2018 20:06:43 +0000
Message-ID: <40141.c387187440@nixpkgs.nixlore.dev>
In-Reply-To: <40141@nixpkgs.nixlore.dev>
References: <40141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40141#issuecomment-387187440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40141&attempt_id=ea4d525a-86d2-4ebf-93cd-9cc580e3c81a)

Attempted: iml

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/iml-1.0.5'
make[1]: Leaving directory '/build/iml-1.0.5'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1g1gafgjkb7nl4j826q54m6g40qn4pb7-iml-1.0.5
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1g1gafgjkb7nl4j826q54m6g40qn4pb7-iml-1.0.5/lib
patching script interpreter paths in /nix/store/1g1gafgjkb7nl4j826q54m6g40qn4pb7-iml-1.0.5
checking for references to /build in /nix/store/1g1gafgjkb7nl4j826q54m6g40qn4pb7-iml-1.0.5...
```
