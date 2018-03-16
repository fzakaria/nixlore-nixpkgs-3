From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpx: init at 2.5.2
Date: Fri, 16 Mar 2018 17:13:34 +0000
Message-ID: <37150.c373782650@nixpkgs.nixlore.dev>
In-Reply-To: <37150@nixpkgs.nixlore.dev>
References: <37150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37150#issuecomment-373782650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37150&attempt_id=7b473ed1-47ab-431c-b912-0b28d0005ecc)

Attempted: gpx

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3j4gk5k0s059a923myylj4rpfgp9gfcl-gpx-2.5.2
shrinking /nix/store/3j4gk5k0s059a923myylj4rpfgp9gfcl-gpx-2.5.2/bin/machines
shrinking /nix/store/3j4gk5k0s059a923myylj4rpfgp9gfcl-gpx-2.5.2/bin/s3gdump
shrinking /nix/store/3j4gk5k0s059a923myylj4rpfgp9gfcl-gpx-2.5.2/bin/gpx
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3j4gk5k0s059a923myylj4rpfgp9gfcl-gpx-2.5.2/bin
patching script interpreter paths in /nix/store/3j4gk5k0s059a923myylj4rpfgp9gfcl-gpx-2.5.2
checking for references to /build in /nix/store/3j4gk5k0s059a923myylj4rpfgp9gfcl-gpx-2.5.2...
/nix/store/3j4gk5k0s059a923myylj4rpfgp9gfcl-gpx-2.5.2
```
