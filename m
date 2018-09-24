From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzy: 0.9 -> 1.0
Date: Mon, 24 Sep 2018 20:09:44 +0000
Message-ID: <47295.c424107874@nixpkgs.nixlore.dev>
In-Reply-To: <47295@nixpkgs.nixlore.dev>
References: <47295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47295#issuecomment-424107874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47295&attempt_id=44f9d6e7-8a1d-45b0-84cc-e9904d082e04)

Attempted: fzy

Partial log (click to expand)
```
chmod 644 /nix/store/qg1r5nb5l1z2nra5iklw22alyldqgh21-fzy-1.0/share/man/man1/fzy.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qg1r5nb5l1z2nra5iklw22alyldqgh21-fzy-1.0
shrinking /nix/store/qg1r5nb5l1z2nra5iklw22alyldqgh21-fzy-1.0/bin/fzy
gzipping man pages under /nix/store/qg1r5nb5l1z2nra5iklw22alyldqgh21-fzy-1.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qg1r5nb5l1z2nra5iklw22alyldqgh21-fzy-1.0/bin
patching script interpreter paths in /nix/store/qg1r5nb5l1z2nra5iklw22alyldqgh21-fzy-1.0
checking for references to /build in /nix/store/qg1r5nb5l1z2nra5iklw22alyldqgh21-fzy-1.0...
/nix/store/qg1r5nb5l1z2nra5iklw22alyldqgh21-fzy-1.0
```
