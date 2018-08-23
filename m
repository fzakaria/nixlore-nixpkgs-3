From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 0.9.0 -> 0.9.2
Date: Thu, 23 Aug 2018 22:51:09 +0000
Message-ID: <45519.c415596104@nixpkgs.nixlore.dev>
In-Reply-To: <45519@nixpkgs.nixlore.dev>
References: <45519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45519#issuecomment-415596104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45519&attempt_id=94194fdc-e2ae-46a5-b57b-3819aec2130f)

Attempted: drumkv1

Partial log (click to expand)
```
shrinking /nix/store/1g3c3p10jjkfmcdnd48a4zi76z9siniv-drumkv1-0.9.2/lib/lv2/drumkv1.lv2/drumkv1.so
shrinking /nix/store/1g3c3p10jjkfmcdnd48a4zi76z9siniv-drumkv1-0.9.2/lib/libdrumkv1_ui.so.0.9.2
shrinking /nix/store/1g3c3p10jjkfmcdnd48a4zi76z9siniv-drumkv1-0.9.2/lib/libdrumkv1.so.0.9.2
gzipping man pages under /nix/store/1g3c3p10jjkfmcdnd48a4zi76z9siniv-drumkv1-0.9.2/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/1g3c3p10jjkfmcdnd48a4zi76z9siniv-drumkv1-0.9.2/lib  /nix/store/1g3c3p10jjkfmcdnd48a4zi76z9siniv-drumkv1-0.9.2/bin
patching script interpreter paths in /nix/store/1g3c3p10jjkfmcdnd48a4zi76z9siniv-drumkv1-0.9.2
checking for references to /build in /nix/store/1g3c3p10jjkfmcdnd48a4zi76z9siniv-drumkv1-0.9.2...
postPatchMkspecs
/nix/store/1g3c3p10jjkfmcdnd48a4zi76z9siniv-drumkv1-0.9.2
```
