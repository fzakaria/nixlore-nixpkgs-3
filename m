From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: 3.9.1 -> 3.9.2
Date: Fri, 30 Mar 2018 18:04:40 +0000
Message-ID: <38134.c377584820@nixpkgs.nixlore.dev>
In-Reply-To: <38134@nixpkgs.nixlore.dev>
References: <38134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38134#issuecomment-377584820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38134&attempt_id=473eecf4-0c23-41fa-946a-8138a1f1d550)

Attempted: supercollider

Partial log (click to expand)
```
shrinking /nix/store/ms7nwf23cqfh3mi913brinbvns3xkswq-supercollider-3.9.2/lib/SuperCollider/plugins/MulAddUGens_supernova.so
shrinking /nix/store/ms7nwf23cqfh3mi913brinbvns3xkswq-supercollider-3.9.2/lib/SuperCollider/plugins/UIUGens_supernova.so
shrinking /nix/store/ms7nwf23cqfh3mi913brinbvns3xkswq-supercollider-3.9.2/lib/SuperCollider/plugins/IOUGens_supernova.so
shrinking /nix/store/ms7nwf23cqfh3mi913brinbvns3xkswq-supercollider-3.9.2/lib/SuperCollider/plugins/ML_UGens.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ms7nwf23cqfh3mi913brinbvns3xkswq-supercollider-3.9.2/lib  /nix/store/ms7nwf23cqfh3mi913brinbvns3xkswq-supercollider-3.9.2/bin
patching script interpreter paths in /nix/store/ms7nwf23cqfh3mi913brinbvns3xkswq-supercollider-3.9.2
checking for references to /build in /nix/store/ms7nwf23cqfh3mi913brinbvns3xkswq-supercollider-3.9.2...
postPatchMkspecs
postPatchMkspecs
```
