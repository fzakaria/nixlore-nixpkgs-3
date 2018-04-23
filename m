From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: Restrict `find` to files
Date: Mon, 23 Apr 2018 19:07:32 +0000
Message-ID: <34968.c383688052@nixpkgs.nixlore.dev>
In-Reply-To: <34968@nixpkgs.nixlore.dev>
References: <34968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34968#issuecomment-383688052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34968&attempt_id=4f0fc376-531b-4020-b07f-3e38e6fa4d52)

Attempted: fd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/9kngrkc3srrixsbwd3fkq7n1mi73jwp1-fd-7.0.0/man to /nix/store/9kngrkc3srrixsbwd3fkq7n1mi73jwp1-fd-7.0.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/9kngrkc3srrixsbwd3fkq7n1mi73jwp1-fd-7.0.0
shrinking /nix/store/9kngrkc3srrixsbwd3fkq7n1mi73jwp1-fd-7.0.0/bin/fd
gzipping man pages under /nix/store/9kngrkc3srrixsbwd3fkq7n1mi73jwp1-fd-7.0.0/share/man/
strip is /nix/store/65ir27a74jycbnjfn1w6n5z701js27di-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9kngrkc3srrixsbwd3fkq7n1mi73jwp1-fd-7.0.0/bin
patching script interpreter paths in /nix/store/9kngrkc3srrixsbwd3fkq7n1mi73jwp1-fd-7.0.0
checking for references to /build in /nix/store/9kngrkc3srrixsbwd3fkq7n1mi73jwp1-fd-7.0.0...
/nix/store/9kngrkc3srrixsbwd3fkq7n1mi73jwp1-fd-7.0.0
```
