From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: 0.13.68 -> 0.13.69
Date: Wed, 23 May 2018 23:55:16 +0000
Message-ID: <41004.c391540322@nixpkgs.nixlore.dev>
In-Reply-To: <41004@nixpkgs.nixlore.dev>
References: <41004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41004#issuecomment-391540322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41004&attempt_id=dd76a267-9faa-462b-872d-775ea5f5a88f)

Attempted: zziplib

Partial log (click to expand)
```
shrinking /nix/store/jpf85al23p8zrqqp65cim4h7q4m6c7vc-zziplib-0.13.69/bin/unzip-mem
shrinking /nix/store/jpf85al23p8zrqqp65cim4h7q4m6c7vc-zziplib-0.13.69/lib/libzzipwrap-0.so.13.0.69
shrinking /nix/store/jpf85al23p8zrqqp65cim4h7q4m6c7vc-zziplib-0.13.69/lib/libzzip-0.so.13.0.69
shrinking /nix/store/jpf85al23p8zrqqp65cim4h7q4m6c7vc-zziplib-0.13.69/lib/libzzipfseeko-0.so.13.0.69
shrinking /nix/store/jpf85al23p8zrqqp65cim4h7q4m6c7vc-zziplib-0.13.69/lib/libzzipmmapped-0.so.13.0.69
gzipping man pages under /nix/store/jpf85al23p8zrqqp65cim4h7q4m6c7vc-zziplib-0.13.69/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jpf85al23p8zrqqp65cim4h7q4m6c7vc-zziplib-0.13.69/lib  /nix/store/jpf85al23p8zrqqp65cim4h7q4m6c7vc-zziplib-0.13.69/bin
patching script interpreter paths in /nix/store/jpf85al23p8zrqqp65cim4h7q4m6c7vc-zziplib-0.13.69
checking for references to /build in /nix/store/jpf85al23p8zrqqp65cim4h7q4m6c7vc-zziplib-0.13.69...
```
