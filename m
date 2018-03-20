From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-validate: 1.12.3 -> 1.12.4
Date: Tue, 20 Mar 2018 11:53:32 +0000
Message-ID: <37436.c374570461@nixpkgs.nixlore.dev>
In-Reply-To: <37436@nixpkgs.nixlore.dev>
References: <37436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37436#issuecomment-374570461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37436&attempt_id=6f3fba72-bbeb-4f01-ba61-1a78301fe27a)

Attempted: gst_all_1.gst-validate

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/4z8j17mi91jsnm4ysj62gxw51lf53187-gst-validate-1.12.4/share': Directory not empty
Removing /nix/store/4z8j17mi91jsnm4ysj62gxw51lf53187-gst-validate-1.12.4/share/gtk-doc
rmdir: failed to remove '/nix/store/4z8j17mi91jsnm4ysj62gxw51lf53187-gst-validate-1.12.4/share': Directory not empty
Patching '/nix/store/8pl3a6fyfmw8zl5jah58akijk109dz23-gst-validate-1.12.4-dev/lib/pkgconfig/gst-validate-1.0.pc' includedir to output /nix/store/8pl3a6fyfmw8zl5jah58akijk109dz23-gst-validate-1.12.4-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4z8j17mi91jsnm4ysj62gxw51lf53187-gst-validate-1.12.4/lib  /nix/store/4z8j17mi91jsnm4ysj62gxw51lf53187-gst-validate-1.12.4/bin
patching script interpreter paths in /nix/store/4z8j17mi91jsnm4ysj62gxw51lf53187-gst-validate-1.12.4
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8pl3a6fyfmw8zl5jah58akijk109dz23-gst-validate-1.12.4-dev/lib
patching script interpreter paths in /nix/store/8pl3a6fyfmw8zl5jah58akijk109dz23-gst-validate-1.12.4-dev
```
