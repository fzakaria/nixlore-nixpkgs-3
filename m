From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granite: 0.5 -> 5.0
Date: Thu, 16 Aug 2018 10:35:47 +0000
Message-ID: <45099.c413500753@nixpkgs.nixlore.dev>
In-Reply-To: <45099@nixpkgs.nixlore.dev>
References: <45099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45099#issuecomment-413500753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45099&attempt_id=7904bb5e-a9d0-4234-b18e-82480dab7f7d)

Attempted: granite, transporter, regextester, nasc

Partial log (click to expand)
```
-- Compiling GSettings schemas
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/34zfq6l8m0s7w08cmb3yv0q2a5xy706w-regextester-0.1.7/bin/com.github.artemanufrij.regextester
shrinking RPATHs of ELF executables and libraries in /nix/store/34zfq6l8m0s7w08cmb3yv0q2a5xy706w-regextester-0.1.7
shrinking /nix/store/34zfq6l8m0s7w08cmb3yv0q2a5xy706w-regextester-0.1.7/bin/.com.github.artemanufrij.regextester-wrapped
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/34zfq6l8m0s7w08cmb3yv0q2a5xy706w-regextester-0.1.7/bin
patching script interpreter paths in /nix/store/34zfq6l8m0s7w08cmb3yv0q2a5xy706w-regextester-0.1.7
checking for references to /build in /nix/store/34zfq6l8m0s7w08cmb3yv0q2a5xy706w-regextester-0.1.7...
```
