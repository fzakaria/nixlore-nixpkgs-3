From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2goclient: 4.1.0.0 -> 4.1.1.1
Date: Sat, 19 May 2018 21:40:34 +0000
Message-ID: <40793.c390434477@nixpkgs.nixlore.dev>
In-Reply-To: <40793@nixpkgs.nixlore.dev>
References: <40793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40793#issuecomment-390434477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40793&attempt_id=b59ec6ea-8370-4c80-bc6d-49039747e00c)

Attempted: x2goclient

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/min0jl6ysfqw0cli9q4g7c9fcwvybb16-x2goclient-4.1.1.1
shrinking /nix/store/min0jl6ysfqw0cli9q4g7c9fcwvybb16-x2goclient-4.1.1.1/bin/.x2goclient-wrapped
gzipping man pages under /nix/store/min0jl6ysfqw0cli9q4g7c9fcwvybb16-x2goclient-4.1.1.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/min0jl6ysfqw0cli9q4g7c9fcwvybb16-x2goclient-4.1.1.1/bin
patching script interpreter paths in /nix/store/min0jl6ysfqw0cli9q4g7c9fcwvybb16-x2goclient-4.1.1.1
checking for references to /build in /nix/store/min0jl6ysfqw0cli9q4g7c9fcwvybb16-x2goclient-4.1.1.1...
/nix/store/min0jl6ysfqw0cli9q4g7c9fcwvybb16-x2goclient-4.1.1.1
```
