From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Sat, 28 Jul 2018 08:35:26 +0000
Message-ID: <44137.c408592506@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408592506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=6ea113af-9636-4f28-948b-3c4b58b7b62c)

Attempted: gitAndTools.grv, blsd, expect, time

The following builds were skipped because they don't evaluate on aarch64-linux: julia_05, (I, julia, to, out...)

Partial log (click to expand)
```
shrinking /nix/store/s4z26mcr5iskx1dllh8b65zfapgrq321-grv-0.2.0-bin/bin/grv
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4z26mcr5iskx1dllh8b65zfapgrq321-grv-0.2.0-bin/bin
patching script interpreter paths in /nix/store/s4z26mcr5iskx1dllh8b65zfapgrq321-grv-0.2.0-bin
checking for references to /build in /nix/store/s4z26mcr5iskx1dllh8b65zfapgrq321-grv-0.2.0-bin...
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
/nix/store/s4z26mcr5iskx1dllh8b65zfapgrq321-grv-0.2.0-bin
/nix/store/401d35lyhf9gh2l35i39ss67mxc3q79q-blsd-2017-07-27-bin
/nix/store/212w3rrw2ng9hhlzn3kvaqmrw5365i44-expect-5.45.4
/nix/store/mgik9421l1nwgw3i1i1gnzizqqvmq9bg-time-1.9
```
