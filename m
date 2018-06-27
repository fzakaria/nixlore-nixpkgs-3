From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 18.5.0 -> 18.6.0
Date: Wed, 27 Jun 2018 21:00:58 +0000
Message-ID: <42674.c400827560@nixpkgs.nixlore.dev>
In-Reply-To: <42674@nixpkgs.nixlore.dev>
References: <42674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42674#issuecomment-400827560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42674&attempt_id=52d83a0d-4bbc-4e87-a831-55137f2e5a55)

Attempted: smplayer

Partial log (click to expand)
```
shrinking /nix/store/8zf5hprcnf9y9wbi53fjqnv3cxjazh1l-smplayer-18.6.0/bin/simple_web_server
shrinking /nix/store/8zf5hprcnf9y9wbi53fjqnv3cxjazh1l-smplayer-18.6.0/bin/smplayer
gzipping man pages under /nix/store/8zf5hprcnf9y9wbi53fjqnv3cxjazh1l-smplayer-18.6.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8zf5hprcnf9y9wbi53fjqnv3cxjazh1l-smplayer-18.6.0/bin
patching script interpreter paths in /nix/store/8zf5hprcnf9y9wbi53fjqnv3cxjazh1l-smplayer-18.6.0
checking for references to /build in /nix/store/8zf5hprcnf9y9wbi53fjqnv3cxjazh1l-smplayer-18.6.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/8zf5hprcnf9y9wbi53fjqnv3cxjazh1l-smplayer-18.6.0
```
