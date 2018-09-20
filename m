From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidwar: fix build
Date: Thu, 20 Sep 2018 22:10:29 +0000
Message-ID: <47064.c423350532@nixpkgs.nixlore.dev>
In-Reply-To: <47064@nixpkgs.nixlore.dev>
References: <47064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47064#issuecomment-423350532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47064&attempt_id=e724d4ed-63c6-4e18-aa3d-b3dd8c4e6592)

Attempted: liquidwar

Partial log (click to expand)
```
shrinking /nix/store/cnnqly7sjd854c9nx2nss2k3nv5gkx30-liquidwar6-0.6.3902/libexec/liquidwar6scm-test
shrinking /nix/store/cnnqly7sjd854c9nx2nss2k3nv5gkx30-liquidwar6-0.6.3902/libexec/liquidwar6hlp-test
shrinking /nix/store/cnnqly7sjd854c9nx2nss2k3nv5gkx30-liquidwar6-0.6.3902/libexec/liquidwar6dsp-test
shrinking /nix/store/cnnqly7sjd854c9nx2nss2k3nv5gkx30-liquidwar6-0.6.3902/libexec/liquidwar6vox-test
shrinking /nix/store/cnnqly7sjd854c9nx2nss2k3nv5gkx30-liquidwar6-0.6.3902/bin/liquidwar6-0.6
gzipping man pages under /nix/store/cnnqly7sjd854c9nx2nss2k3nv5gkx30-liquidwar6-0.6.3902/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cnnqly7sjd854c9nx2nss2k3nv5gkx30-liquidwar6-0.6.3902/lib  /nix/store/cnnqly7sjd854c9nx2nss2k3nv5gkx30-liquidwar6-0.6.3902/libexec  /nix/store/cnnqly7sjd854c9nx2nss2k3nv5gkx30-liquidwar6-0.6.3902/bin
patching script interpreter paths in /nix/store/cnnqly7sjd854c9nx2nss2k3nv5gkx30-liquidwar6-0.6.3902
checking for references to /build in /nix/store/cnnqly7sjd854c9nx2nss2k3nv5gkx30-liquidwar6-0.6.3902...
```
