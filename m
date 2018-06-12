From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: 1.0.33 -> 10.0.34
Date: Tue, 12 Jun 2018 20:05:41 +0000
Message-ID: <41899.c396716050@nixpkgs.nixlore.dev>
In-Reply-To: <41899@nixpkgs.nixlore.dev>
References: <41899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41899#issuecomment-396716050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41899&attempt_id=290acf63-9c72-4b5e-aaa9-1803a2e940b3)

Attempted: tinc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ya71q9cwjrcm84mrzlr75i6wwc209ga1-tinc-1.0.34
shrinking /nix/store/ya71q9cwjrcm84mrzlr75i6wwc209ga1-tinc-1.0.34/sbin/tincd
gzipping man pages under /nix/store/ya71q9cwjrcm84mrzlr75i6wwc209ga1-tinc-1.0.34/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ya71q9cwjrcm84mrzlr75i6wwc209ga1-tinc-1.0.34/sbin
patching script interpreter paths in /nix/store/ya71q9cwjrcm84mrzlr75i6wwc209ga1-tinc-1.0.34
checking for references to /build in /nix/store/ya71q9cwjrcm84mrzlr75i6wwc209ga1-tinc-1.0.34...
moving /nix/store/ya71q9cwjrcm84mrzlr75i6wwc209ga1-tinc-1.0.34/sbin/* to /nix/store/ya71q9cwjrcm84mrzlr75i6wwc209ga1-tinc-1.0.34/bin
/nix/store/ya71q9cwjrcm84mrzlr75i6wwc209ga1-tinc-1.0.34
```
