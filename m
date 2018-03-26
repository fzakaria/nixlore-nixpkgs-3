From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: 3.9.1 -> 3.9.2
Date: Mon, 26 Mar 2018 06:16:00 +0000
Message-ID: <37844.c376057547@nixpkgs.nixlore.dev>
In-Reply-To: <37844@nixpkgs.nixlore.dev>
References: <37844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37844#issuecomment-376057547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37844&attempt_id=b997eba7-1ca1-4da8-a70a-849de896d36b)

Attempted: supercollider

Partial log (click to expand)
```
shrinking /nix/store/a6z8q6az7fzhh0sp4llp4fzp8c95bm6y-supercollider-3.9.2/lib/SuperCollider/plugins/MulAddUGens_supernova.so
shrinking /nix/store/a6z8q6az7fzhh0sp4llp4fzp8c95bm6y-supercollider-3.9.2/lib/SuperCollider/plugins/UIUGens_supernova.so
shrinking /nix/store/a6z8q6az7fzhh0sp4llp4fzp8c95bm6y-supercollider-3.9.2/lib/SuperCollider/plugins/IOUGens_supernova.so
shrinking /nix/store/a6z8q6az7fzhh0sp4llp4fzp8c95bm6y-supercollider-3.9.2/lib/SuperCollider/plugins/ML_UGens.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a6z8q6az7fzhh0sp4llp4fzp8c95bm6y-supercollider-3.9.2/lib  /nix/store/a6z8q6az7fzhh0sp4llp4fzp8c95bm6y-supercollider-3.9.2/bin
patching script interpreter paths in /nix/store/a6z8q6az7fzhh0sp4llp4fzp8c95bm6y-supercollider-3.9.2
checking for references to /build in /nix/store/a6z8q6az7fzhh0sp4llp4fzp8c95bm6y-supercollider-3.9.2...
postPatchMkspecs
postPatchMkspecs
```
