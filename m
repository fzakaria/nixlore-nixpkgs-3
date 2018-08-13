From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qradiolink: init at 0.5.0
Date: Mon, 13 Aug 2018 23:28:30 +0000
Message-ID: <44954.c412700055@nixpkgs.nixlore.dev>
In-Reply-To: <44954@nixpkgs.nixlore.dev>
References: <44954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44954#issuecomment-412700055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44954&attempt_id=59fd35b5-6011-4bb6-b145-5f7df0a61d67)

Attempted: qradiolink

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mfjcc357vqn697vzjapxcniv2ykvq2a6-qradiolink-0.5.0
shrinking /nix/store/mfjcc357vqn697vzjapxcniv2ykvq2a6-qradiolink-0.5.0/bin/qradiolink
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mfjcc357vqn697vzjapxcniv2ykvq2a6-qradiolink-0.5.0/bin
patching script interpreter paths in /nix/store/mfjcc357vqn697vzjapxcniv2ykvq2a6-qradiolink-0.5.0
checking for references to /build in /nix/store/mfjcc357vqn697vzjapxcniv2ykvq2a6-qradiolink-0.5.0...
/nix/store/mfjcc357vqn697vzjapxcniv2ykvq2a6-qradiolink-0.5.0
```
