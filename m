From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: 5.1.0 -> 5.2.0
Date: Wed, 30 May 2018 08:53:52 +0000
Message-ID: <41248.c393083561@nixpkgs.nixlore.dev>
In-Reply-To: <41248@nixpkgs.nixlore.dev>
References: <41248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41248#issuecomment-393083561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41248&attempt_id=bed19125-c864-4d95-8516-30747d3c84bd)

Attempted: rr

Partial log (click to expand)
```
shrinking /nix/store/yavka83b6xy0fd22d63gvs5jhzq2yl4f-rr-5.2.0/bin/rr
shrinking /nix/store/yavka83b6xy0fd22d63gvs5jhzq2yl4f-rr-5.2.0/bin/rr_exec_stub
cannot find section .dynamic
shrinking /nix/store/yavka83b6xy0fd22d63gvs5jhzq2yl4f-rr-5.2.0/lib/rr/librrpreload.so
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yavka83b6xy0fd22d63gvs5jhzq2yl4f-rr-5.2.0/lib  /nix/store/yavka83b6xy0fd22d63gvs5jhzq2yl4f-rr-5.2.0/bin
patching script interpreter paths in /nix/store/yavka83b6xy0fd22d63gvs5jhzq2yl4f-rr-5.2.0
checking for references to /build in /nix/store/yavka83b6xy0fd22d63gvs5jhzq2yl4f-rr-5.2.0...
cannot find section .dynamic
/nix/store/yavka83b6xy0fd22d63gvs5jhzq2yl4f-rr-5.2.0
```
