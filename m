From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cedille bug fixes
Date: Tue, 23 Oct 2018 14:44:16 +0000
Message-ID: <48812.c432276601@nixpkgs.nixlore.dev>
In-Reply-To: <48812@nixpkgs.nixlore.dev>
References: <48812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48812#issuecomment-432276601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48812&attempt_id=38d27e19-1522-403e-bcc4-c926517f07ca)

Attempted: cedille

Partial log (click to expand)
```
shrinking /nix/store/bm2dhi8iryvf4z4i5qvrakrcxs1f1yp1-cedille-1.0.0/bin/cedille
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bm2dhi8iryvf4z4i5qvrakrcxs1f1yp1-cedille-1.0.0/bin
patching script interpreter paths in /nix/store/bm2dhi8iryvf4z4i5qvrakrcxs1f1yp1-cedille-1.0.0
checking for references to /build in /nix/store/bm2dhi8iryvf4z4i5qvrakrcxs1f1yp1-cedille-1.0.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/cl3vfgsx9l7d7arjal2fz66gl0l7xlvq-cedille-1.0.0-lib
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cl3vfgsx9l7d7arjal2fz66gl0l7xlvq-cedille-1.0.0-lib
checking for references to /build in /nix/store/cl3vfgsx9l7d7arjal2fz66gl0l7xlvq-cedille-1.0.0-lib...
/nix/store/bm2dhi8iryvf4z4i5qvrakrcxs1f1yp1-cedille-1.0.0
```
