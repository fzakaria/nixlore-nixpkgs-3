From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 6.2 -> 6.3
Date: Sat, 10 Nov 2018 03:35:34 +0000
Message-ID: <50111.c437555150@nixpkgs.nixlore.dev>
In-Reply-To: <50111@nixpkgs.nixlore.dev>
References: <50111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50111#issuecomment-437555150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50111&attempt_id=63593087-abcc-42d2-8347-5525b3119c10)

Attempted: gpxsee

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qrbhylqk4zgkh8z17113fr4l83k3xv7x-gpxsee-6.3
shrinking /nix/store/qrbhylqk4zgkh8z17113fr4l83k3xv7x-gpxsee-6.3/bin/GPXSee
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qrbhylqk4zgkh8z17113fr4l83k3xv7x-gpxsee-6.3/bin
patching script interpreter paths in /nix/store/qrbhylqk4zgkh8z17113fr4l83k3xv7x-gpxsee-6.3
checking for references to /build in /nix/store/qrbhylqk4zgkh8z17113fr4l83k3xv7x-gpxsee-6.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/qrbhylqk4zgkh8z17113fr4l83k3xv7x-gpxsee-6.3
```
