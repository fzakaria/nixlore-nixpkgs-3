From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [17.09] quassel: 0.12.4 fix RCE & DOS
Date: Sat, 28 Apr 2018 09:45:58 +0000
Message-ID: <39644.c385160033@nixpkgs.nixlore.dev>
In-Reply-To: <39644@nixpkgs.nixlore.dev>
References: <39644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39644#issuecomment-385160033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39644&attempt_id=dc44aa2c-8acc-4ea5-94dd-4d40d0fc2aea)

Attempted: quassel

Partial log (click to expand)
```
-- Installing: /nix/store/8dysxkm887g9fxkv7mv44vg8hrfs868c-quassel-kf5-0.12.4/bin/quassel
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8dysxkm887g9fxkv7mv44vg8hrfs868c-quassel-kf5-0.12.4
shrinking /nix/store/8dysxkm887g9fxkv7mv44vg8hrfs868c-quassel-kf5-0.12.4/bin/.quassel-wrapped
stripping (with flags -S) in /nix/store/8dysxkm887g9fxkv7mv44vg8hrfs868c-quassel-kf5-0.12.4/bin
patching script interpreter paths in /nix/store/8dysxkm887g9fxkv7mv44vg8hrfs868c-quassel-kf5-0.12.4
/nix/store/8dysxkm887g9fxkv7mv44vg8hrfs868c-quassel-kf5-0.12.4/share/quassel/scripts/inxi: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/8dysxkm887g9fxkv7mv44vg8hrfs868c-quassel-kf5-0.12.4...
/nix/store/8dysxkm887g9fxkv7mv44vg8hrfs868c-quassel-kf5-0.12.4
```
