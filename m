From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.9.0 -> 2.9.2
Date: Mon, 19 Nov 2018 22:44:39 +0000
Message-ID: <50798.c440069348@nixpkgs.nixlore.dev>
In-Reply-To: <50798@nixpkgs.nixlore.dev>
References: <50798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50798#issuecomment-440069348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50798&attempt_id=ec8759fb-b02e-49f7-83bd-800946591d63)

Attempted: eccodes

Partial log (click to expand)
```
shrinking /nix/store/4z84hggk03a12v9lfh0ssz2ndmnxx1xi-eccodes-2.9.2/bin/grib_get_data
shrinking /nix/store/4z84hggk03a12v9lfh0ssz2ndmnxx1xi-eccodes-2.9.2/bin/grib_copy
shrinking /nix/store/4z84hggk03a12v9lfh0ssz2ndmnxx1xi-eccodes-2.9.2/bin/gts_copy
shrinking /nix/store/4z84hggk03a12v9lfh0ssz2ndmnxx1xi-eccodes-2.9.2/bin/bufr_dump
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4z84hggk03a12v9lfh0ssz2ndmnxx1xi-eccodes-2.9.2/lib  /nix/store/4z84hggk03a12v9lfh0ssz2ndmnxx1xi-eccodes-2.9.2/bin
patching script interpreter paths in /nix/store/4z84hggk03a12v9lfh0ssz2ndmnxx1xi-eccodes-2.9.2
/nix/store/4z84hggk03a12v9lfh0ssz2ndmnxx1xi-eccodes-2.9.2/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4z84hggk03a12v9lfh0ssz2ndmnxx1xi-eccodes-2.9.2...
/nix/store/4z84hggk03a12v9lfh0ssz2ndmnxx1xi-eccodes-2.9.2
```
