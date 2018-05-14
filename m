From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstrm: 0.3.2 -> 0.4.0
Date: Mon, 14 May 2018 10:34:48 +0000
Message-ID: <40489.c388772338@nixpkgs.nixlore.dev>
In-Reply-To: <40489@nixpkgs.nixlore.dev>
References: <40489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40489#issuecomment-388772338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40489&attempt_id=9e0a7a9e-4f1b-4923-9a6c-b4f0950ab8a4)

Attempted: fstrm

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7npcl0q7bbyipa5ic7am3n2kll73b168-fstrm-0.4.0/lib
patching script interpreter paths in /nix/store/7npcl0q7bbyipa5ic7am3n2kll73b168-fstrm-0.4.0
checking for references to /build in /nix/store/7npcl0q7bbyipa5ic7am3n2kll73b168-fstrm-0.4.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/d19c7ghjpi9gfz8lbyf1cq6n0a8zl8vr-fstrm-0.4.0-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d19c7ghjpi9gfz8lbyf1cq6n0a8zl8vr-fstrm-0.4.0-dev/lib
patching script interpreter paths in /nix/store/d19c7ghjpi9gfz8lbyf1cq6n0a8zl8vr-fstrm-0.4.0-dev
checking for references to /build in /nix/store/d19c7ghjpi9gfz8lbyf1cq6n0a8zl8vr-fstrm-0.4.0-dev...
/nix/store/jdznj1503zq6py7rx0xrgnsdzzb0kg1j-fstrm-0.4.0-bin
```
