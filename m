From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash_extender: init at 2017-04-10
Date: Sun, 28 Jan 2018 23:14:12 +0000
Message-ID: <33253.r92069967@nixpkgs.nixlore.dev>
In-Reply-To: <33253@nixpkgs.nixlore.dev>
References: <33253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33253#pullrequestreview-92069967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33253)

Partial log (click to expand)
```
[LD] hash_extender_test
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w1fjvjkc2z72kc8jfxmq2vnnn79hjdfv-hash_extender-2017-04-10
shrinking /nix/store/w1fjvjkc2z72kc8jfxmq2vnnn79hjdfv-hash_extender-2017-04-10/bin/hash_extender
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w1fjvjkc2z72kc8jfxmq2vnnn79hjdfv-hash_extender-2017-04-10/bin
patching script interpreter paths in /nix/store/w1fjvjkc2z72kc8jfxmq2vnnn79hjdfv-hash_extender-2017-04-10
checking for references to /build in /nix/store/w1fjvjkc2z72kc8jfxmq2vnnn79hjdfv-hash_extender-2017-04-10...
/nix/store/w1fjvjkc2z72kc8jfxmq2vnnn79hjdfv-hash_extender-2017-04-10
```
