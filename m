From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: 3.7.0 -> 4.0.0
Date: Wed, 24 Oct 2018 18:44:05 +0000
Message-ID: <49068.c432780767@nixpkgs.nixlore.dev>
In-Reply-To: <49068@nixpkgs.nixlore.dev>
References: <49068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49068#issuecomment-432780767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49068&attempt_id=15ffb9ff-c6ae-4437-83b8-58e8c526d5f6)

Attempted: antibody

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q18na4a21fp5ncv8qq7w5qg9jgw4c7cg-antibody-4.0.0-bin
shrinking /nix/store/q18na4a21fp5ncv8qq7w5qg9jgw4c7cg-antibody-4.0.0-bin/bin/antibody
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q18na4a21fp5ncv8qq7w5qg9jgw4c7cg-antibody-4.0.0-bin/bin
patching script interpreter paths in /nix/store/q18na4a21fp5ncv8qq7w5qg9jgw4c7cg-antibody-4.0.0-bin
checking for references to /build in /nix/store/q18na4a21fp5ncv8qq7w5qg9jgw4c7cg-antibody-4.0.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/q18na4a21fp5ncv8qq7w5qg9jgw4c7cg-antibody-4.0.0-bin
```
