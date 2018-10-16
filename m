From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 5.18 -> 6.2
Date: Tue, 16 Oct 2018 05:31:30 +0000
Message-ID: <48513.c430106160@nixpkgs.nixlore.dev>
In-Reply-To: <48513@nixpkgs.nixlore.dev>
References: <48513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48513#issuecomment-430106160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48513&attempt_id=ef5fe02d-e7a6-4840-be26-196a349f62b8)

Attempted: gpxsee

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i90hrf39rwj66885wpsh553r2a8m2aka-gpxsee-6.2
shrinking /nix/store/i90hrf39rwj66885wpsh553r2a8m2aka-gpxsee-6.2/bin/GPXSee
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i90hrf39rwj66885wpsh553r2a8m2aka-gpxsee-6.2/bin
patching script interpreter paths in /nix/store/i90hrf39rwj66885wpsh553r2a8m2aka-gpxsee-6.2
checking for references to /build in /nix/store/i90hrf39rwj66885wpsh553r2a8m2aka-gpxsee-6.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/i90hrf39rwj66885wpsh553r2a8m2aka-gpxsee-6.2
```
