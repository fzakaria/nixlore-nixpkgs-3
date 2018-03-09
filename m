From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: 1.25.8 -> 1.25.10
Date: Fri, 09 Mar 2018 10:04:58 +0000
Message-ID: <36623.c371769151@nixpkgs.nixlore.dev>
In-Reply-To: <36623@nixpkgs.nixlore.dev>
References: <36623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36623#issuecomment-371769151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36623&attempt_id=39a89b4b-868e-4628-afc0-432deb3261e1)

Partial log (click to expand)
```
shrinking /nix/store/rgia6rq0wy3w9s4c00c2w1fimfzq2zqw-mpg123-1.25.10/lib/mpg123/output_alsa.so
shrinking /nix/store/rgia6rq0wy3w9s4c00c2w1fimfzq2zqw-mpg123-1.25.10/lib/mpg123/output_dummy.so
shrinking /nix/store/rgia6rq0wy3w9s4c00c2w1fimfzq2zqw-mpg123-1.25.10/lib/libout123.so.0.2.2
shrinking /nix/store/rgia6rq0wy3w9s4c00c2w1fimfzq2zqw-mpg123-1.25.10/lib/libmpg123.so.0.44.8
gzipping man pages under /nix/store/rgia6rq0wy3w9s4c00c2w1fimfzq2zqw-mpg123-1.25.10/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgia6rq0wy3w9s4c00c2w1fimfzq2zqw-mpg123-1.25.10/lib  /nix/store/rgia6rq0wy3w9s4c00c2w1fimfzq2zqw-mpg123-1.25.10/bin
patching script interpreter paths in /nix/store/rgia6rq0wy3w9s4c00c2w1fimfzq2zqw-mpg123-1.25.10
checking for references to /build in /nix/store/rgia6rq0wy3w9s4c00c2w1fimfzq2zqw-mpg123-1.25.10...
/nix/store/rgia6rq0wy3w9s4c00c2w1fimfzq2zqw-mpg123-1.25.10
```
