From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 6.2 -> 6.3
Date: Sat, 10 Nov 2018 03:37:28 +0000
Message-ID: <50111.c437555229@nixpkgs.nixlore.dev>
In-Reply-To: <50111@nixpkgs.nixlore.dev>
References: <50111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50111#issuecomment-437555229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50111&attempt_id=bdb1da56-2112-4f64-96fa-2bc34164b14e)

Attempted: gpxsee

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xc2k2dpvq4jzhns6hlwhk9yjmp5sv0lz-gpxsee-6.3
shrinking /nix/store/xc2k2dpvq4jzhns6hlwhk9yjmp5sv0lz-gpxsee-6.3/bin/GPXSee
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xc2k2dpvq4jzhns6hlwhk9yjmp5sv0lz-gpxsee-6.3/bin
patching script interpreter paths in /nix/store/xc2k2dpvq4jzhns6hlwhk9yjmp5sv0lz-gpxsee-6.3
checking for references to /build in /nix/store/xc2k2dpvq4jzhns6hlwhk9yjmp5sv0lz-gpxsee-6.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/xc2k2dpvq4jzhns6hlwhk9yjmp5sv0lz-gpxsee-6.3
```
