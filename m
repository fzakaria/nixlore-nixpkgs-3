From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex: 0.7 -> 0.8.0
Date: Sun, 26 Aug 2018 20:12:16 +0000
Message-ID: <45639.c416067551@nixpkgs.nixlore.dev>
In-Reply-To: <45639@nixpkgs.nixlore.dev>
References: <45639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45639#issuecomment-416067551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45639&attempt_id=cf5d2e0e-d38e-4917-8625-6cd6af163b4e)

Attempted: dex

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/qgfgcyabml89hzhq85xg1vr9fwizhfmj-dex-0.8.0/man to /nix/store/qgfgcyabml89hzhq85xg1vr9fwizhfmj-dex-0.8.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/qgfgcyabml89hzhq85xg1vr9fwizhfmj-dex-0.8.0
gzipping man pages under /nix/store/qgfgcyabml89hzhq85xg1vr9fwizhfmj-dex-0.8.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qgfgcyabml89hzhq85xg1vr9fwizhfmj-dex-0.8.0/bin
patching script interpreter paths in /nix/store/qgfgcyabml89hzhq85xg1vr9fwizhfmj-dex-0.8.0
/nix/store/qgfgcyabml89hzhq85xg1vr9fwizhfmj-dex-0.8.0/bin/dex: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/5674cf2n5yy83s5ksg7y3wk006byc7y3-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/qgfgcyabml89hzhq85xg1vr9fwizhfmj-dex-0.8.0...
/nix/store/qgfgcyabml89hzhq85xg1vr9fwizhfmj-dex-0.8.0
```
