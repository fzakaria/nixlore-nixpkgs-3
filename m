From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] communi: fix darwin build
Date: Sat, 17 Mar 2018 18:36:33 +0000
Message-ID: <37253.c373942672@nixpkgs.nixlore.dev>
In-Reply-To: <37253@nixpkgs.nixlore.dev>
References: <37253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37253#issuecomment-373942672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37253&attempt_id=5c1886e6-f5b9-4a36-a708-5c887aa68dd5)

Attempted: communi

Partial log (click to expand)
```
shrinking /nix/store/a0vsn7pbv3nhd2vl2071c3d9nf82cria-communi-3.5.0/lib/communi/plugins/libfilterplugin.so
shrinking /nix/store/a0vsn7pbv3nhd2vl2071c3d9nf82cria-communi-3.5.0/lib/communi/plugins/libmessageseenplugin.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0vsn7pbv3nhd2vl2071c3d9nf82cria-communi-3.5.0/lib  /nix/store/a0vsn7pbv3nhd2vl2071c3d9nf82cria-communi-3.5.0/bin
patching script interpreter paths in /nix/store/a0vsn7pbv3nhd2vl2071c3d9nf82cria-communi-3.5.0
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/a0vsn7pbv3nhd2vl2071c3d9nf82cria-communi-3.5.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/a0vsn7pbv3nhd2vl2071c3d9nf82cria-communi-3.5.0
```
