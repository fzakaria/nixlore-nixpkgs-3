From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.5
Date: Fri, 09 Mar 2018 19:54:31 +0000
Message-ID: <36682.c371927832@nixpkgs.nixlore.dev>
In-Reply-To: <36682@nixpkgs.nixlore.dev>
References: <36682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36682#issuecomment-371927832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36682&attempt_id=3b7f0ba6-8f9e-4d2e-b566-6cd58afe80b0)

Partial log (click to expand)
```
 core and contribs in /nix/store/acapg3gkki6miqgp0q3k2zdqbb3d10xw-sbcl-1.4.5/lib/sbcl/

Documentation:
 man /nix/store/acapg3gkki6miqgp0q3k2zdqbb3d10xw-sbcl-1.4.5/share/man/man1/sbcl.1
post-installation fixup
gzipping man pages under /nix/store/acapg3gkki6miqgp0q3k2zdqbb3d10xw-sbcl-1.4.5/share/man/
strip is /nix/store/sd1yb0p2yx3ak2qkz1a687zw5zlmbnzg-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/acapg3gkki6miqgp0q3k2zdqbb3d10xw-sbcl-1.4.5/lib  /nix/store/acapg3gkki6miqgp0q3k2zdqbb3d10xw-sbcl-1.4.5/bin
patching script interpreter paths in /nix/store/acapg3gkki6miqgp0q3k2zdqbb3d10xw-sbcl-1.4.5
/nix/store/acapg3gkki6miqgp0q3k2zdqbb3d10xw-sbcl-1.4.5
```
