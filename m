From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20171219 -> 20180710
Date: Sun, 15 Jul 2018 09:43:28 +0000
Message-ID: <43563.c405079422@nixpkgs.nixlore.dev>
In-Reply-To: <43563@nixpkgs.nixlore.dev>
References: <43563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43563#issuecomment-405079422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43563&attempt_id=1f3c8d5a-982b-47cf-aa35-0d3e8a20bf6f)

Attempted: eclib

Partial log (click to expand)
```
shrinking /nix/store/xq6y4znivp7wxznghiqanbhlc3ih3xb3-eclib-20180710/bin/reduce_quartics
shrinking /nix/store/xq6y4znivp7wxznghiqanbhlc3ih3xb3-eclib-20180710/bin/mwrank
shrinking /nix/store/xq6y4znivp7wxznghiqanbhlc3ih3xb3-eclib-20180710/bin/aplist
shrinking /nix/store/xq6y4znivp7wxznghiqanbhlc3ih3xb3-eclib-20180710/lib/libec.so.4.0.0
gzipping man pages under /nix/store/xq6y4znivp7wxznghiqanbhlc3ih3xb3-eclib-20180710/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xq6y4znivp7wxznghiqanbhlc3ih3xb3-eclib-20180710/lib  /nix/store/xq6y4znivp7wxznghiqanbhlc3ih3xb3-eclib-20180710/bin 
patching script interpreter paths in /nix/store/xq6y4znivp7wxznghiqanbhlc3ih3xb3-eclib-20180710
checking for references to /tmp/nix-build-eclib-20180710.drv-0 in /nix/store/xq6y4znivp7wxznghiqanbhlc3ih3xb3-eclib-20180710...
/nix/store/xq6y4znivp7wxznghiqanbhlc3ih3xb3-eclib-20180710
```
