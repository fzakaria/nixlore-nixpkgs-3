From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osmium-tool: init at 1.9.1 incl. dependencies
Date: Wed, 07 Nov 2018 08:16:19 +0000
Message-ID: <49429.c436540507@nixpkgs.nixlore.dev>
In-Reply-To: <49429@nixpkgs.nixlore.dev>
References: <49429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49429#issuecomment-436540507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49429&attempt_id=fee5bb8a-bef7-417f-97d5-d267858b684b)

Attempted: protozero, libosmium, osmium-tool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lh7gp6drwb8yas6dzgg882rfrf1p4z5b-osmium-tool-1.9.1
shrinking /nix/store/lh7gp6drwb8yas6dzgg882rfrf1p4z5b-osmium-tool-1.9.1/bin/osmium
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lh7gp6drwb8yas6dzgg882rfrf1p4z5b-osmium-tool-1.9.1/bin
patching script interpreter paths in /nix/store/lh7gp6drwb8yas6dzgg882rfrf1p4z5b-osmium-tool-1.9.1
checking for references to /build in /nix/store/lh7gp6drwb8yas6dzgg882rfrf1p4z5b-osmium-tool-1.9.1...
/nix/store/qv3pk65w3fddik9psbn6if10akgz5zxg-protozero-1.6.3
/nix/store/vjydlz4jqfxid69mjiyywlsk5mcff7nk-libosmium-2.14.2
/nix/store/lh7gp6drwb8yas6dzgg882rfrf1p4z5b-osmium-tool-1.9.1
```
