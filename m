From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.0 -> 9.12.1
Date: Sat, 17 Mar 2018 19:49:22 +0000
Message-ID: <37274.c373947786@nixpkgs.nixlore.dev>
In-Reply-To: <37274@nixpkgs.nixlore.dev>
References: <37274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37274#issuecomment-373947786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37274&attempt_id=e3cfd5ca-fdcc-4813-b98c-69c7dd2e8110)

Attempted: bind

Partial log (click to expand)
```
gzipping man pages under /nix/store/305qzf6nf8xfis4f0s0v3hp1lhrwnj3a-bind-9.12.1-man/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/305qzf6nf8xfis4f0s0v3hp1lhrwnj3a-bind-9.12.1-man
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s57ijcxplnp72rdk5xcaql5im1l6wigy-bind-9.12.1-dnsutils/bin
patching script interpreter paths in /nix/store/s57ijcxplnp72rdk5xcaql5im1l6wigy-bind-9.12.1-dnsutils
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1l9p33s5j3d46vgbhkcwpzspwy5ipa1x-bind-9.12.1-host/bin
patching script interpreter paths in /nix/store/1l9p33s5j3d46vgbhkcwpzspwy5ipa1x-bind-9.12.1-host
/nix/store/gjlvsq6qa3y2ij5ashh645vlp4j7y0vj-bind-9.12.1
```
