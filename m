From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.4.1 -> 0.4.2
Date: Fri, 25 May 2018 11:00:33 +0000
Message-ID: <41077.c392018477@nixpkgs.nixlore.dev>
In-Reply-To: <41077@nixpkgs.nixlore.dev>
References: <41077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41077#issuecomment-392018477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41077&attempt_id=d3253bba-720e-4ebd-9a2c-49e8e3bce4b8)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kf70nwa70r5qsps7bbb0b5fnv70lbfgv-nheko-0.4.2
shrinking /nix/store/kf70nwa70r5qsps7bbb0b5fnv70lbfgv-nheko-0.4.2/bin/nheko
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kf70nwa70r5qsps7bbb0b5fnv70lbfgv-nheko-0.4.2/bin
patching script interpreter paths in /nix/store/kf70nwa70r5qsps7bbb0b5fnv70lbfgv-nheko-0.4.2
checking for references to /build in /nix/store/kf70nwa70r5qsps7bbb0b5fnv70lbfgv-nheko-0.4.2...
postPatchMkspecs
/nix/store/kf70nwa70r5qsps7bbb0b5fnv70lbfgv-nheko-0.4.2
```
