From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bleachbit: 1.12 -> 2.0
Date: Thu, 08 Mar 2018 15:42:32 +0000
Message-ID: <36478.c371525950@nixpkgs.nixlore.dev>
In-Reply-To: <36478@nixpkgs.nixlore.dev>
References: <36478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36478#issuecomment-371525950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36478&attempt_id=748360f5-c94d-47f8-8f12-56a94a772d04)

Partial log (click to expand)
```
Installing collected packages: bleachbit
Successfully installed bleachbit-2.0
/private/tmp/nix-build-bleachbit-2.0.drv-0/bleachbit-2.0
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r67wgcba321fajgcqm6ajq0lwj3whkj4-bleachbit-2.0/lib  /nix/store/r67wgcba321fajgcqm6ajq0lwj3whkj4-bleachbit-2.0/bin
patching script interpreter paths in /nix/store/r67wgcba321fajgcqm6ajq0lwj3whkj4-bleachbit-2.0
wrapping `/nix/store/r67wgcba321fajgcqm6ajq0lwj3whkj4-bleachbit-2.0/bin/bleachbit'...
/nix/store/r67wgcba321fajgcqm6ajq0lwj3whkj4-bleachbit-2.0
```
