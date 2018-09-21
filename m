From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: 1.6.3 -> 1.6.5
Date: Fri, 21 Sep 2018 01:11:34 +0000
Message-ID: <47091.c423382244@nixpkgs.nixlore.dev>
In-Reply-To: <47091@nixpkgs.nixlore.dev>
References: <47091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47091#issuecomment-423382244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47091&attempt_id=65b13c70-ec53-4ce1-83ed-ba07523df81b)

Attempted: apr

Partial log (click to expand)
```
Patching '/nix/store/d6rlx5644z80v7wkj0la71ms3zj9yh39-apr-1.6.5-dev/lib/pkgconfig/apr-1.pc' includedir to output /nix/store/d6rlx5644z80v7wkj0la71ms3zj9yh39-apr-1.6.5-dev
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x23ws2vk99hy1s9jw0mw7bk2w8qk6wyn-apr-1.6.5/lib
patching script interpreter paths in /nix/store/x23ws2vk99hy1s9jw0mw7bk2w8qk6wyn-apr-1.6.5
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d6rlx5644z80v7wkj0la71ms3zj9yh39-apr-1.6.5-dev/lib  /nix/store/d6rlx5644z80v7wkj0la71ms3zj9yh39-apr-1.6.5-dev/bin
patching script interpreter paths in /nix/store/d6rlx5644z80v7wkj0la71ms3zj9yh39-apr-1.6.5-dev
/nix/store/d6rlx5644z80v7wkj0la71ms3zj9yh39-apr-1.6.5-dev/bin/apr-1-config: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/d6rlx5644z80v7wkj0la71ms3zj9yh39-apr-1.6.5-dev/share/build/mkdir.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/x23ws2vk99hy1s9jw0mw7bk2w8qk6wyn-apr-1.6.5
```
