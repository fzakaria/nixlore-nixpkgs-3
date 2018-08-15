From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.6 -> 4.7.9
Date: Wed, 15 Aug 2018 22:55:13 +0000
Message-ID: <45090.c413364760@nixpkgs.nixlore.dev>
In-Reply-To: <45090@nixpkgs.nixlore.dev>
References: <45090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45090#issuecomment-413364760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45090&attempt_id=25ab744c-6f38-4532-be95-f7b15d576f96)

Attempted: samba

Partial log (click to expand)
```
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bvycbff25k3w1z0yvazripqi3r9ndqqm-samba-4.7.9-dev/lib
patching script interpreter paths in /nix/store/bvycbff25k3w1z0yvazripqi3r9ndqqm-samba-4.7.9-dev
checking for references to /build in /nix/store/bvycbff25k3w1z0yvazripqi3r9ndqqm-samba-4.7.9-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/brxngszzgdiqg9rw0ysjg35p94lj4mqh-samba-4.7.9-man
gzipping man pages under /nix/store/brxngszzgdiqg9rw0ysjg35p94lj4mqh-samba-4.7.9-man/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/brxngszzgdiqg9rw0ysjg35p94lj4mqh-samba-4.7.9-man
checking for references to /build in /nix/store/brxngszzgdiqg9rw0ysjg35p94lj4mqh-samba-4.7.9-man...
/nix/store/gbqaf838rh6hak40mj2gmgfm4pii6384-samba-4.7.9
```
