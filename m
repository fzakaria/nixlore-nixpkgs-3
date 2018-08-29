From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vala: 0.34.17 -> 0.34.18, 0.36.13 -> 0.36.15, 0.38.9 -> 0.38.10, 0.40.6 -> 0.40.9
Date: Wed, 29 Aug 2018 11:11:06 +0000
Message-ID: <45743.c416915144@nixpkgs.nixlore.dev>
In-Reply-To: <45743@nixpkgs.nixlore.dev>
References: <45743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45743#issuecomment-416915144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45743&attempt_id=909c2def-73a1-42d9-9cf2-6d66fac4adb7)

Attempted: vala_0_34, vala_0_36, vala_0_38

Partial log (click to expand)
```
gzipping man pages under /nix/store/mc4qw2jb1rhgqn01dwwac684y6y0km4f-vala-0.38.10/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mc4qw2jb1rhgqn01dwwac684y6y0km4f-vala-0.38.10/lib  /nix/store/mc4qw2jb1rhgqn01dwwac684y6y0km4f-vala-0.38.10/bin
patching script interpreter paths in /nix/store/mc4qw2jb1rhgqn01dwwac684y6y0km4f-vala-0.38.10
/nix/store/mc4qw2jb1rhgqn01dwwac684y6y0km4f-vala-0.38.10/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bshkp87k3c7f7gyj80s1mx0nz7197rls-vala-0.38.10-devdoc
/nix/store/hig90zkhmh5wa8ar8ldphjr41p89n1sm-vala-0.34.18
/nix/store/6ybifpy0qisx7br15rz0p8fkkx61g4ci-vala-0.36.15
/nix/store/mc4qw2jb1rhgqn01dwwac684y6y0km4f-vala-0.38.10
```
