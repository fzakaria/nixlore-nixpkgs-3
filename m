From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pyrseas: init at 0.8.0
Date: Mon, 29 Jan 2018 17:15:31 +0000
Message-ID: <34225.r92282275@nixpkgs.nixlore.dev>
In-Reply-To: <34225@nixpkgs.nixlore.dev>
References: <34225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34225#pullrequestreview-92282275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34225)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1y5agz75k2hrv6wligbmpdhfazfhpdkr-pyrseas-0.8.0
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1y5agz75k2hrv6wligbmpdhfazfhpdkr-pyrseas-0.8.0/lib  /nix/store/1y5agz75k2hrv6wligbmpdhfazfhpdkr-pyrseas-0.8.0/bin
patching script interpreter paths in /nix/store/1y5agz75k2hrv6wligbmpdhfazfhpdkr-pyrseas-0.8.0
checking for references to /build in /nix/store/1y5agz75k2hrv6wligbmpdhfazfhpdkr-pyrseas-0.8.0...
wrapping `/nix/store/1y5agz75k2hrv6wligbmpdhfazfhpdkr-pyrseas-0.8.0/bin/dbaugment'...
wrapping `/nix/store/1y5agz75k2hrv6wligbmpdhfazfhpdkr-pyrseas-0.8.0/bin/yamltodb'...
wrapping `/nix/store/1y5agz75k2hrv6wligbmpdhfazfhpdkr-pyrseas-0.8.0/bin/dbtoyaml'...
/nix/store/1y5agz75k2hrv6wligbmpdhfazfhpdkr-pyrseas-0.8.0
```
