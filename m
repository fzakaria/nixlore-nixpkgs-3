From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.8.9 -> 1.8.13
Date: Sun, 05 Aug 2018 14:37:50 +0000
Message-ID: <44487.c410524438@nixpkgs.nixlore.dev>
In-Reply-To: <44487@nixpkgs.nixlore.dev>
References: <44487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44487#issuecomment-410524438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44487&attempt_id=96f950cf-7af0-485a-9a06-4f5aa6d077ed)

Attempted: haproxy

Partial log (click to expand)
```
moving /nix/store/4n6jls5y936dl08qygdv4czk1g218a9v-haproxy-1.8.13/doc to /nix/store/4n6jls5y936dl08qygdv4czk1g218a9v-haproxy-1.8.13/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/4n6jls5y936dl08qygdv4czk1g218a9v-haproxy-1.8.13
shrinking /nix/store/4n6jls5y936dl08qygdv4czk1g218a9v-haproxy-1.8.13/sbin/haproxy
gzipping man pages under /nix/store/4n6jls5y936dl08qygdv4czk1g218a9v-haproxy-1.8.13/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4n6jls5y936dl08qygdv4czk1g218a9v-haproxy-1.8.13/sbin
patching script interpreter paths in /nix/store/4n6jls5y936dl08qygdv4czk1g218a9v-haproxy-1.8.13
checking for references to /build in /nix/store/4n6jls5y936dl08qygdv4czk1g218a9v-haproxy-1.8.13...
moving /nix/store/4n6jls5y936dl08qygdv4czk1g218a9v-haproxy-1.8.13/sbin/* to /nix/store/4n6jls5y936dl08qygdv4czk1g218a9v-haproxy-1.8.13/bin
/nix/store/4n6jls5y936dl08qygdv4czk1g218a9v-haproxy-1.8.13
```
