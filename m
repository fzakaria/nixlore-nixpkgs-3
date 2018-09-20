From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.27.1 -> 2.28
Date: Thu, 20 Sep 2018 21:00:10 +0000
Message-ID: <47055.c423331514@nixpkgs.nixlore.dev>
In-Reply-To: <47055@nixpkgs.nixlore.dev>
References: <47055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47055#issuecomment-423331514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47055&attempt_id=7304c280-a794-415a-a32a-0493f416ec9b)

Attempted: feh

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/6jn5xyj2gy7qqbvl758dggkmbw1vm2pc-feh-2.28/share': Directory not empty
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6jn5xyj2gy7qqbvl758dggkmbw1vm2pc-feh-2.28/bin
patching script interpreter paths in /nix/store/6jn5xyj2gy7qqbvl758dggkmbw1vm2pc-feh-2.28
gzipping man pages under /nix/store/gyypnm81sx6f09chh7i3mry37h4n93aw-feh-2.28-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/gyypnm81sx6f09chh7i3mry37h4n93aw-feh-2.28-man
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/imhkya30x4g8xqsarh9zqp2yqiddyyhb-feh-2.28-doc
/nix/store/6jn5xyj2gy7qqbvl758dggkmbw1vm2pc-feh-2.28
```
