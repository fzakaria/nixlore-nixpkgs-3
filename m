From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftag: init at 1.0.4
Date: Sat, 08 Sep 2018 09:15:23 +0000
Message-ID: <45666.c419625968@nixpkgs.nixlore.dev>
In-Reply-To: <45666@nixpkgs.nixlore.dev>
References: <45666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45666#issuecomment-419625968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45666&attempt_id=6fdaf0d1-b390-4550-827c-3b0f28c5ab0c)

Attempted: pdftag

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/74a1yhs8bk561gxpxjbfxn9zqqkhp8z4-pdftag-1.0.4/bin/pdftag
shrinking RPATHs of ELF executables and libraries in /nix/store/74a1yhs8bk561gxpxjbfxn9zqqkhp8z4-pdftag-1.0.4
shrinking /nix/store/74a1yhs8bk561gxpxjbfxn9zqqkhp8z4-pdftag-1.0.4/bin/.pdftag-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/74a1yhs8bk561gxpxjbfxn9zqqkhp8z4-pdftag-1.0.4/bin
patching script interpreter paths in /nix/store/74a1yhs8bk561gxpxjbfxn9zqqkhp8z4-pdftag-1.0.4
checking for references to /build in /nix/store/74a1yhs8bk561gxpxjbfxn9zqqkhp8z4-pdftag-1.0.4...
/nix/store/74a1yhs8bk561gxpxjbfxn9zqqkhp8z4-pdftag-1.0.4
```
