From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 0.9.0 -> 0.9.2
Date: Thu, 23 Aug 2018 22:45:23 +0000
Message-ID: <45519.c415594716@nixpkgs.nixlore.dev>
In-Reply-To: <45519@nixpkgs.nixlore.dev>
References: <45519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45519#issuecomment-415594716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45519&attempt_id=1cd6808b-98bd-4e76-b552-09b3b6306dc4)

Attempted: drumkv1

Partial log (click to expand)
```
shrinking /nix/store/sly7crb7s44ill8i9h14vpbddknrpk78-drumkv1-0.9.2/lib/libdrumkv1.so.0.9.2
shrinking /nix/store/sly7crb7s44ill8i9h14vpbddknrpk78-drumkv1-0.9.2/lib/libdrumkv1_ui.so.0.9.2
shrinking /nix/store/sly7crb7s44ill8i9h14vpbddknrpk78-drumkv1-0.9.2/bin/drumkv1_jack
gzipping man pages under /nix/store/sly7crb7s44ill8i9h14vpbddknrpk78-drumkv1-0.9.2/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/sly7crb7s44ill8i9h14vpbddknrpk78-drumkv1-0.9.2/lib  /nix/store/sly7crb7s44ill8i9h14vpbddknrpk78-drumkv1-0.9.2/bin
patching script interpreter paths in /nix/store/sly7crb7s44ill8i9h14vpbddknrpk78-drumkv1-0.9.2
checking for references to /build in /nix/store/sly7crb7s44ill8i9h14vpbddknrpk78-drumkv1-0.9.2...
postPatchMkspecs
/nix/store/sly7crb7s44ill8i9h14vpbddknrpk78-drumkv1-0.9.2
```
