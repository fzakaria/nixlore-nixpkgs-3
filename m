From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcm2ps: 8.13.21 -> 8.13.22
Date: Fri, 25 May 2018 02:09:29 +0000
Message-ID: <41066.c391919985@nixpkgs.nixlore.dev>
In-Reply-To: <41066@nixpkgs.nixlore.dev>
References: <41066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41066#issuecomment-391919985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41066&attempt_id=2aa1b199-7f85-4290-98f2-41b84c82f1f3)

Attempted: abcm2ps

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
moving /nix/store/qjai0khrlrd3l4inv3r7ng8r4h9fmqqq-abcm2ps-8.13.22/doc to /nix/store/qjai0khrlrd3l4inv3r7ng8r4h9fmqqq-abcm2ps-8.13.22/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/qjai0khrlrd3l4inv3r7ng8r4h9fmqqq-abcm2ps-8.13.22
shrinking /nix/store/qjai0khrlrd3l4inv3r7ng8r4h9fmqqq-abcm2ps-8.13.22/bin/abcm2ps
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qjai0khrlrd3l4inv3r7ng8r4h9fmqqq-abcm2ps-8.13.22/bin
patching script interpreter paths in /nix/store/qjai0khrlrd3l4inv3r7ng8r4h9fmqqq-abcm2ps-8.13.22
checking for references to /build in /nix/store/qjai0khrlrd3l4inv3r7ng8r4h9fmqqq-abcm2ps-8.13.22...
/nix/store/qjai0khrlrd3l4inv3r7ng8r4h9fmqqq-abcm2ps-8.13.22
```
