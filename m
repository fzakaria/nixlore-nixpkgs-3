From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unetbootin: 657 -> 661
Date: Tue, 05 Jun 2018 23:21:48 +0000
Message-ID: <41514.c394891201@nixpkgs.nixlore.dev>
In-Reply-To: <41514@nixpkgs.nixlore.dev>
References: <41514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41514#issuecomment-394891201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41514&attempt_id=7280a903-b8e4-43e0-a45f-18410d193068)

Attempted: unetbootin

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/25pjsiav4kpzyvms0a24zfmm3267nsq9-unetbootin-661
shrinking /nix/store/25pjsiav4kpzyvms0a24zfmm3267nsq9-unetbootin-661/bin/.unetbootin-wrapped
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/25pjsiav4kpzyvms0a24zfmm3267nsq9-unetbootin-661/bin
patching script interpreter paths in /nix/store/25pjsiav4kpzyvms0a24zfmm3267nsq9-unetbootin-661
checking for references to /build in /nix/store/25pjsiav4kpzyvms0a24zfmm3267nsq9-unetbootin-661...
/nix/store/25pjsiav4kpzyvms0a24zfmm3267nsq9-unetbootin-661
```
