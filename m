From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flock: init at 0.2.3
Date: Wed, 21 Feb 2018 02:06:20 +0000
Message-ID: <35074.c367189490@nixpkgs.nixlore.dev>
In-Reply-To: <35074@nixpkgs.nixlore.dev>
References: <35074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35074#issuecomment-367189490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35074&attempt_id=809a02c2-18bb-4b2d-b25b-779b99313daf)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/af876lnwvyb5lp897cg58wq68z17gd47-flock-0.2.3
shrinking /nix/store/af876lnwvyb5lp897cg58wq68z17gd47-flock-0.2.3/bin/flock
gzipping man pages under /nix/store/af876lnwvyb5lp897cg58wq68z17gd47-flock-0.2.3/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/af876lnwvyb5lp897cg58wq68z17gd47-flock-0.2.3/bin
patching script interpreter paths in /nix/store/af876lnwvyb5lp897cg58wq68z17gd47-flock-0.2.3
checking for references to /build in /nix/store/af876lnwvyb5lp897cg58wq68z17gd47-flock-0.2.3...
/nix/store/af876lnwvyb5lp897cg58wq68z17gd47-flock-0.2.3
```
