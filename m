From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.fiona: 1.7.13 -> 1.8a2
Date: Wed, 24 Oct 2018 15:05:17 +0000
Message-ID: <49021.c432697343@nixpkgs.nixlore.dev>
In-Reply-To: <49021@nixpkgs.nixlore.dev>
References: <49021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49021#issuecomment-432697343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49021&attempt_id=054195dd-d38f-4248-8a2c-ba56056404e1)

Attempted: python36Packages.fiona

Partial log (click to expand)
```
shrinking /nix/store/125p2a7hydxvsbxf9mlq11a0mv8k61y4-python3.6-Fiona-1.8a2/lib/python3.6/site-packages/fiona/_shim.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/125p2a7hydxvsbxf9mlq11a0mv8k61y4-python3.6-Fiona-1.8a2/lib/python3.6/site-packages/fiona/_transform.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/125p2a7hydxvsbxf9mlq11a0mv8k61y4-python3.6-Fiona-1.8a2/lib/python3.6/site-packages/fiona/ogrext.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/125p2a7hydxvsbxf9mlq11a0mv8k61y4-python3.6-Fiona-1.8a2/lib/python3.6/site-packages/fiona/schema.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/125p2a7hydxvsbxf9mlq11a0mv8k61y4-python3.6-Fiona-1.8a2/lib  /nix/store/125p2a7hydxvsbxf9mlq11a0mv8k61y4-python3.6-Fiona-1.8a2/bin
patching script interpreter paths in /nix/store/125p2a7hydxvsbxf9mlq11a0mv8k61y4-python3.6-Fiona-1.8a2
checking for references to /build in /nix/store/125p2a7hydxvsbxf9mlq11a0mv8k61y4-python3.6-Fiona-1.8a2...
wrapping `/nix/store/125p2a7hydxvsbxf9mlq11a0mv8k61y4-python3.6-Fiona-1.8a2/bin/fio'...
/nix/store/125p2a7hydxvsbxf9mlq11a0mv8k61y4-python3.6-Fiona-1.8a2
```
