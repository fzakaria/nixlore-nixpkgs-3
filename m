From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix efivar cross compilation
Date: Wed, 28 Nov 2018 13:11:48 +0000
Message-ID: <51175.c442441573@nixpkgs.nixlore.dev>
In-Reply-To: <51175@nixpkgs.nixlore.dev>
References: <51175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51175#issuecomment-442441573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51175&attempt_id=a59db959-926f-4182-9c27-732296454498)

Attempted: efivar

Partial log (click to expand)
```
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x2n3mzzrwc9d3700pcicx8fmnv32vck2-efivar-36-dev/lib
patching script interpreter paths in /nix/store/x2n3mzzrwc9d3700pcicx8fmnv32vck2-efivar-36-dev
checking for references to /build in /nix/store/x2n3mzzrwc9d3700pcicx8fmnv32vck2-efivar-36-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/01nwixngy9la1iw0dnp3l3ldym963hfb-efivar-36-man
gzipping man pages under /nix/store/01nwixngy9la1iw0dnp3l3ldym963hfb-efivar-36-man/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/01nwixngy9la1iw0dnp3l3ldym963hfb-efivar-36-man
checking for references to /build in /nix/store/01nwixngy9la1iw0dnp3l3ldym963hfb-efivar-36-man...
/nix/store/dcsxa74n67ihkz0isq5mvzwcl4gzhlmg-efivar-36-bin
```
