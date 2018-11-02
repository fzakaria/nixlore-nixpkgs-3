From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.3.4.8 -> 0.3.4.9
Date: Fri, 02 Nov 2018 18:54:49 +0000
Message-ID: <49652.c435475712@nixpkgs.nixlore.dev>
In-Reply-To: <49652@nixpkgs.nixlore.dev>
References: <49652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49652#issuecomment-435475712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49652&attempt_id=8093ce1c-b4db-42c7-8c64-be3e4850248c)

Attempted: tor

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vgpwkhx75iil2ajiky8wl1wr116lq9b1-tor-0.3.4.9/bin
patching script interpreter paths in /nix/store/vgpwkhx75iil2ajiky8wl1wr116lq9b1-tor-0.3.4.9
/nix/store/vgpwkhx75iil2ajiky8wl1wr116lq9b1-tor-0.3.4.9/bin/torify: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vgpwkhx75iil2ajiky8wl1wr116lq9b1-tor-0.3.4.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/y7bha3l6j5v696m7n6zwin9gz7ibjl3l-tor-0.3.4.9-geoip
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/y7bha3l6j5v696m7n6zwin9gz7ibjl3l-tor-0.3.4.9-geoip
checking for references to /build in /nix/store/y7bha3l6j5v696m7n6zwin9gz7ibjl3l-tor-0.3.4.9-geoip...
/nix/store/vgpwkhx75iil2ajiky8wl1wr116lq9b1-tor-0.3.4.9
```
