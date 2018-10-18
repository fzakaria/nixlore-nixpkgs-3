From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity: 1.11.10 -> 2.0.8; parity-beta: 2.0.3 -> 2.1.3
Date: Thu, 18 Oct 2018 12:35:56 +0000
Message-ID: <48659.c430991604@nixpkgs.nixlore.dev>
In-Reply-To: <48659@nixpkgs.nixlore.dev>
References: <48659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48659#issuecomment-430991604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48659&attempt_id=d0b9c63b-564f-4e9b-9e59-5f45ab5c8880)

Attempted: parity

Partial log (click to expand)
```
    Finished release [optimized] target(s) in 13m 31s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7npzspzli3qxwgg6sm0gx3sak8ns1ksz-parity-2.0.8
shrinking /nix/store/7npzspzli3qxwgg6sm0gx3sak8ns1ksz-parity-2.0.8/bin/parity
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7npzspzli3qxwgg6sm0gx3sak8ns1ksz-parity-2.0.8/bin
patching script interpreter paths in /nix/store/7npzspzli3qxwgg6sm0gx3sak8ns1ksz-parity-2.0.8
checking for references to /build in /nix/store/7npzspzli3qxwgg6sm0gx3sak8ns1ksz-parity-2.0.8...
/nix/store/7npzspzli3qxwgg6sm0gx3sak8ns1ksz-parity-2.0.8
```
