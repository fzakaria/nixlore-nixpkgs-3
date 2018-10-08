From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: 18.06.0->18.10.0
Date: Mon, 08 Oct 2018 19:22:01 +0000
Message-ID: <48067.c427950322@nixpkgs.nixlore.dev>
In-Reply-To: <48067@nixpkgs.nixlore.dev>
References: <48067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48067#issuecomment-427950322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48067&attempt_id=edf8eb0e-4055-49d8-a124-4208637e06cd)

Attempted: limesuite

Partial log (click to expand)
```
shrinking /nix/store/4v3ljwfzq8bl4yvqlbx2a6pb7fnk0gqx-limesuite-18.10.0/bin/LimeUtil
shrinking /nix/store/4v3ljwfzq8bl4yvqlbx2a6pb7fnk0gqx-limesuite-18.10.0/bin/LimeSuiteGUI
shrinking /nix/store/4v3ljwfzq8bl4yvqlbx2a6pb7fnk0gqx-limesuite-18.10.0/bin/LimeQuickTest
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4v3ljwfzq8bl4yvqlbx2a6pb7fnk0gqx-limesuite-18.10.0/lib  /nix/store/4v3ljwfzq8bl4yvqlbx2a6pb7fnk0gqx-limesuite-18.10.0/bin
patching script interpreter paths in /nix/store/4v3ljwfzq8bl4yvqlbx2a6pb7fnk0gqx-limesuite-18.10.0
/nix/store/4v3ljwfzq8bl4yvqlbx2a6pb7fnk0gqx-limesuite-18.10.0/share/Lime/Desktop/uninstall: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/4v3ljwfzq8bl4yvqlbx2a6pb7fnk0gqx-limesuite-18.10.0/share/Lime/Desktop/install: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4v3ljwfzq8bl4yvqlbx2a6pb7fnk0gqx-limesuite-18.10.0...
/nix/store/4v3ljwfzq8bl4yvqlbx2a6pb7fnk0gqx-limesuite-18.10.0
```
