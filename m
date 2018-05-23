From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsynth: 0.5.0 -> 0.5.1
Date: Wed, 23 May 2018 03:23:56 +0000
Message-ID: <40954.c391208383@nixpkgs.nixlore.dev>
In-Reply-To: <40954@nixpkgs.nixlore.dev>
References: <40954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40954#issuecomment-391208383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40954&attempt_id=b27fc43f-31eb-4e47-9eab-7bda181e1223)

Attempted: qsynth

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lxxxay2rydqi95x3d5ahjbc8ffig37a1-qsynth-0.5.1
shrinking /nix/store/lxxxay2rydqi95x3d5ahjbc8ffig37a1-qsynth-0.5.1/bin/qsynth
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lxxxay2rydqi95x3d5ahjbc8ffig37a1-qsynth-0.5.1/bin
patching script interpreter paths in /nix/store/lxxxay2rydqi95x3d5ahjbc8ffig37a1-qsynth-0.5.1
checking for references to /build in /nix/store/lxxxay2rydqi95x3d5ahjbc8ffig37a1-qsynth-0.5.1...
postPatchMkspecs
/nix/store/lxxxay2rydqi95x3d5ahjbc8ffig37a1-qsynth-0.5.1
```
