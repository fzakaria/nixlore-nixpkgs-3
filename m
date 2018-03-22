From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Thu, 22 Mar 2018 23:48:22 +0000
Message-ID: <37668.c375494162@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-375494162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=d1078b70-8fd0-4903-8231-7b744ec41670)

Attempted: libvpx

Partial log (click to expand)
```
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfajn03l83y24lv251bm34y53i3sxsxq-libvpx-1.7.0-bin/bin
patching script interpreter paths in /nix/store/dfajn03l83y24lv251bm34y53i3sxsxq-libvpx-1.7.0-bin
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qah32fqlmwkjd7zz02nznnlfrp71lb45-libvpx-1.7.0-dev/lib
patching script interpreter paths in /nix/store/qah32fqlmwkjd7zz02nznnlfrp71lb45-libvpx-1.7.0-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/00mq3hh1q7psi82y6r10rr1hzvrwl2k5-libvpx-1.7.0/lib
patching script interpreter paths in /nix/store/00mq3hh1q7psi82y6r10rr1hzvrwl2k5-libvpx-1.7.0
/nix/store/dfajn03l83y24lv251bm34y53i3sxsxq-libvpx-1.7.0-bin
```
