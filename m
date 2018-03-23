From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 18.2.2 -> 18.3.0
Date: Fri, 23 Mar 2018 06:02:30 +0000
Message-ID: <37683.c375554145@nixpkgs.nixlore.dev>
In-Reply-To: <37683@nixpkgs.nixlore.dev>
References: <37683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37683#issuecomment-375554145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37683&attempt_id=b94262fe-62c5-40b3-b684-5eb7d12f7d1e)

Attempted: smplayer

Partial log (click to expand)
```
shrinking /nix/store/haxk05kyzxff7n4jsiqsr36vqljrqgmb-smplayer-18.3.0/bin/simple_web_server
shrinking /nix/store/haxk05kyzxff7n4jsiqsr36vqljrqgmb-smplayer-18.3.0/bin/smplayer
gzipping man pages under /nix/store/haxk05kyzxff7n4jsiqsr36vqljrqgmb-smplayer-18.3.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/haxk05kyzxff7n4jsiqsr36vqljrqgmb-smplayer-18.3.0/bin
patching script interpreter paths in /nix/store/haxk05kyzxff7n4jsiqsr36vqljrqgmb-smplayer-18.3.0
checking for references to /build in /nix/store/haxk05kyzxff7n4jsiqsr36vqljrqgmb-smplayer-18.3.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/haxk05kyzxff7n4jsiqsr36vqljrqgmb-smplayer-18.3.0
```
