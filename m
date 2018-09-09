From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] watchexec: darwin support
Date: Sun, 09 Sep 2018 20:38:32 +0000
Message-ID: <46313.c419743369@nixpkgs.nixlore.dev>
In-Reply-To: <46313@nixpkgs.nixlore.dev>
References: <46313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46313#issuecomment-419743369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46313&attempt_id=6c7d60af-17ad-4089-a70d-7c22fc114a89)

Attempted: watchexec

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5a9jh5d133drgkgllyb9brdy766mrg5a-watchexec-1.9.0
shrinking /nix/store/5a9jh5d133drgkgllyb9brdy766mrg5a-watchexec-1.9.0/bin/watchexec
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5a9jh5d133drgkgllyb9brdy766mrg5a-watchexec-1.9.0/bin
patching script interpreter paths in /nix/store/5a9jh5d133drgkgllyb9brdy766mrg5a-watchexec-1.9.0
checking for references to /build in /nix/store/5a9jh5d133drgkgllyb9brdy766mrg5a-watchexec-1.9.0...
/nix/store/5a9jh5d133drgkgllyb9brdy766mrg5a-watchexec-1.9.0
```
