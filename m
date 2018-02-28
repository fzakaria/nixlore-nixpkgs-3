From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 2.10.5 -> 2.11.0
Date: Wed, 28 Feb 2018 04:28:06 +0000
Message-ID: <36021.c369117885@nixpkgs.nixlore.dev>
In-Reply-To: <36021@nixpkgs.nixlore.dev>
References: <36021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36021#issuecomment-369117885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36021&attempt_id=e613c317-705d-4f93-8765-bdc8697b76da)

Partial log (click to expand)
```
shrinking /nix/store/fyr0pcs63da1b0bl8qfq0pgjj01s8xh9-skrooge-2.11.0/lib/libskgbankgui.so.2.11.0
shrinking /nix/store/fyr0pcs63da1b0bl8qfq0pgjj01s8xh9-skrooge-2.11.0/lib/libskgbasegui.so.2.11.0
shrinking /nix/store/fyr0pcs63da1b0bl8qfq0pgjj01s8xh9-skrooge-2.11.0/lib/libskgbankmodeler.so.2.11.0
shrinking /nix/store/fyr0pcs63da1b0bl8qfq0pgjj01s8xh9-skrooge-2.11.0/lib/libskgbasemodeler.so.2.11.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fyr0pcs63da1b0bl8qfq0pgjj01s8xh9-skrooge-2.11.0/lib  /nix/store/fyr0pcs63da1b0bl8qfq0pgjj01s8xh9-skrooge-2.11.0/bin 
patching script interpreter paths in /nix/store/fyr0pcs63da1b0bl8qfq0pgjj01s8xh9-skrooge-2.11.0
checking for references to /tmp/nix-build-skrooge-2.11.0.drv-0 in /nix/store/fyr0pcs63da1b0bl8qfq0pgjj01s8xh9-skrooge-2.11.0...
postPatchMkspecs
postPatchMkspecs
```
