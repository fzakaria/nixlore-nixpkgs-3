From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthv1: 0.8.6 -> 0.9.0
Date: Thu, 15 Mar 2018 16:22:42 +0000
Message-ID: <37119.c373436251@nixpkgs.nixlore.dev>
In-Reply-To: <37119@nixpkgs.nixlore.dev>
References: <37119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37119#issuecomment-373436251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37119&attempt_id=7052c8b4-5067-4380-9297-b24e702cdd75)

Attempted: synthv1

Partial log (click to expand)
```
shrinking /nix/store/xn775251xcr8bnkpzqwicv0sq0fv2nb3-synthv1-0.9.0/lib/libsynthv1.so.0.9.0
shrinking /nix/store/xn775251xcr8bnkpzqwicv0sq0fv2nb3-synthv1-0.9.0/lib/libsynthv1_ui.so.0.9.0
gzipping man pages under /nix/store/xn775251xcr8bnkpzqwicv0sq0fv2nb3-synthv1-0.9.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xn775251xcr8bnkpzqwicv0sq0fv2nb3-synthv1-0.9.0/lib  /nix/store/xn775251xcr8bnkpzqwicv0sq0fv2nb3-synthv1-0.9.0/bin 
patching script interpreter paths in /nix/store/xn775251xcr8bnkpzqwicv0sq0fv2nb3-synthv1-0.9.0
checking for references to /tmp/nix-build-synthv1-0.9.0.drv-0 in /nix/store/xn775251xcr8bnkpzqwicv0sq0fv2nb3-synthv1-0.9.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/xn775251xcr8bnkpzqwicv0sq0fv2nb3-synthv1-0.9.0
```
