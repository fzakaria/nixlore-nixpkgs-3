From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Sat, 27 Oct 2018 15:47:19 +0000
Message-ID: <49270.c433631670@nixpkgs.nixlore.dev>
In-Reply-To: <49270@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#issuecomment-433631670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49270&attempt_id=586af252-9a53-4cad-8f5c-fdcc3fdf1d00)

Attempted: gnupg, pinentry

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qih13s7bkzxli6y0m16dnrhdr5lr1rjz-pinentry-1.1.0-gnome3/bin
patching script interpreter paths in /nix/store/qih13s7bkzxli6y0m16dnrhdr5lr1rjz-pinentry-1.1.0-gnome3
checking for references to /build in /nix/store/qih13s7bkzxli6y0m16dnrhdr5lr1rjz-pinentry-1.1.0-gnome3...
shrinking RPATHs of ELF executables and libraries in /nix/store/8bs47idc4dbkk3ng9mffn978fy92wqk4-pinentry-1.1.0-emacs
shrinking /nix/store/8bs47idc4dbkk3ng9mffn978fy92wqk4-pinentry-1.1.0-emacs/bin/pinentry-emacs
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8bs47idc4dbkk3ng9mffn978fy92wqk4-pinentry-1.1.0-emacs/bin
patching script interpreter paths in /nix/store/8bs47idc4dbkk3ng9mffn978fy92wqk4-pinentry-1.1.0-emacs
checking for references to /build in /nix/store/8bs47idc4dbkk3ng9mffn978fy92wqk4-pinentry-1.1.0-emacs...
postPatchMkspecs
```
