From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Monero for upcoming hard fork
Date: Sun, 14 Oct 2018 00:54:57 +0000
Message-ID: <48301.c429587394@nixpkgs.nixlore.dev>
In-Reply-To: <48301@nixpkgs.nixlore.dev>
References: <48301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48301#issuecomment-429587394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48301&attempt_id=39e8c48c-1ed4-4e30-8bd9-f7eb0e13313a)

Attempted: monero-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/07l1cjrm5vz27ykb3gq3rya6xb5q0d1g-monero-gui-0.13.0.2
shrinking /nix/store/07l1cjrm5vz27ykb3gq3rya6xb5q0d1g-monero-gui-0.13.0.2/bin/monero-wallet-gui
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/07l1cjrm5vz27ykb3gq3rya6xb5q0d1g-monero-gui-0.13.0.2/bin
patching script interpreter paths in /nix/store/07l1cjrm5vz27ykb3gq3rya6xb5q0d1g-monero-gui-0.13.0.2
checking for references to /build in /nix/store/07l1cjrm5vz27ykb3gq3rya6xb5q0d1g-monero-gui-0.13.0.2...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/07l1cjrm5vz27ykb3gq3rya6xb5q0d1g-monero-gui-0.13.0.2
```
