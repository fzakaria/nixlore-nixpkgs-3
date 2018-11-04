From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phototonic: 1.7.1 -> 2.1
Date: Sun, 04 Nov 2018 15:16:56 +0000
Message-ID: <49751.c435677994@nixpkgs.nixlore.dev>
In-Reply-To: <49751@nixpkgs.nixlore.dev>
References: <49751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49751#issuecomment-435677994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49751&attempt_id=c74d5045-b0bb-4dbc-bf92-2a587e3dd1af)

Attempted: phototonic

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fd47yahmiysm4b02xn31lk0i0iccwhpz-phototonic-2.1
shrinking /nix/store/fd47yahmiysm4b02xn31lk0i0iccwhpz-phototonic-2.1/bin/phototonic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fd47yahmiysm4b02xn31lk0i0iccwhpz-phototonic-2.1/bin
patching script interpreter paths in /nix/store/fd47yahmiysm4b02xn31lk0i0iccwhpz-phototonic-2.1
checking for references to /build in /nix/store/fd47yahmiysm4b02xn31lk0i0iccwhpz-phototonic-2.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/fd47yahmiysm4b02xn31lk0i0iccwhpz-phototonic-2.1
```
