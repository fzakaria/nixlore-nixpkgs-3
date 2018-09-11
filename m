From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_import: 1.4 -> 1.5
Date: Tue, 11 Sep 2018 05:38:39 +0000
Message-ID: <46489.c420152935@nixpkgs.nixlore.dev>
In-Reply-To: <46489@nixpkgs.nixlore.dev>
References: <46489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46489#issuecomment-420152935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46489&attempt_id=04ad0095-98f4-4ee2-b0b8-54dab4432225)

Attempted: fstar, pyre

Partial log (click to expand)
```
Successfully installed pyre-check-0.0.11
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fq0y285gm5xfidp57br634bliw8r6kf8-pyre-check-0.0.11
shrinking /nix/store/fq0y285gm5xfidp57br634bliw8r6kf8-pyre-check-0.0.11/bin/pyre.bin
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fq0y285gm5xfidp57br634bliw8r6kf8-pyre-check-0.0.11/lib  /nix/store/fq0y285gm5xfidp57br634bliw8r6kf8-pyre-check-0.0.11/bin
patching script interpreter paths in /nix/store/fq0y285gm5xfidp57br634bliw8r6kf8-pyre-check-0.0.11
checking for references to /build in /nix/store/fq0y285gm5xfidp57br634bliw8r6kf8-pyre-check-0.0.11...
wrapping `/nix/store/fq0y285gm5xfidp57br634bliw8r6kf8-pyre-check-0.0.11/bin/pyre'...
```
