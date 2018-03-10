From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.6 -> 2.7
Date: Sat, 10 Mar 2018 02:27:39 +0000
Message-ID: <36721.c371995366@nixpkgs.nixlore.dev>
In-Reply-To: <36721@nixpkgs.nixlore.dev>
References: <36721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36721#issuecomment-371995366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36721&attempt_id=8af85bb7-b9a7-4ec0-86a0-b42b563ad5ce)

Partial log (click to expand)
```
-- Installing: /nix/store/2zg0fa1iz7h42vl6iyvybap3zbicbbs9-x265-2.7/include/x265_config.h
-- Installing: /nix/store/2zg0fa1iz7h42vl6iyvybap3zbicbbs9-x265-2.7/lib/libx265.151.dylib
-- Installing: /nix/store/2zg0fa1iz7h42vl6iyvybap3zbicbbs9-x265-2.7/lib/libx265.dylib
-- Installing: /nix/store/2zg0fa1iz7h42vl6iyvybap3zbicbbs9-x265-2.7/lib/pkgconfig/x265.pc
-- Installing: /nix/store/2zg0fa1iz7h42vl6iyvybap3zbicbbs9-x265-2.7/bin/x265
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2zg0fa1iz7h42vl6iyvybap3zbicbbs9-x265-2.7/lib  /nix/store/2zg0fa1iz7h42vl6iyvybap3zbicbbs9-x265-2.7/bin
patching script interpreter paths in /nix/store/2zg0fa1iz7h42vl6iyvybap3zbicbbs9-x265-2.7
/nix/store/2zg0fa1iz7h42vl6iyvybap3zbicbbs9-x265-2.7
```
