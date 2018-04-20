From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 4.0.0 -> 4.1.0
Date: Fri, 20 Apr 2018 13:01:33 +0000
Message-ID: <39240.c383088472@nixpkgs.nixlore.dev>
In-Reply-To: <39240@nixpkgs.nixlore.dev>
References: <39240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39240#issuecomment-383088472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39240&attempt_id=52fcf527-4f7d-4c04-a3cb-48800e4586cc)

Attempted: flacon

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dx13fywdrc5h85bg20a8jdz72ag3n8xp-flacon-4.1.0
shrinking /nix/store/dx13fywdrc5h85bg20a8jdz72ag3n8xp-flacon-4.1.0/bin/.flacon-wrapped
gzipping man pages under /nix/store/dx13fywdrc5h85bg20a8jdz72ag3n8xp-flacon-4.1.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dx13fywdrc5h85bg20a8jdz72ag3n8xp-flacon-4.1.0/bin
patching script interpreter paths in /nix/store/dx13fywdrc5h85bg20a8jdz72ag3n8xp-flacon-4.1.0
checking for references to /build in /nix/store/dx13fywdrc5h85bg20a8jdz72ag3n8xp-flacon-4.1.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/dx13fywdrc5h85bg20a8jdz72ag3n8xp-flacon-4.1.0
```
