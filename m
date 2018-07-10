From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofer: init at 1.3.2
Date: Tue, 10 Jul 2018 21:07:38 +0000
Message-ID: <43248.c403966262@nixpkgs.nixlore.dev>
In-Reply-To: <43248@nixpkgs.nixlore.dev>
References: <43248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43248#issuecomment-403966262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43248&attempt_id=5d99946f-ee74-41f3-9730-30407e4853c0)

Attempted: spoofer, spoofer-gui

Partial log (click to expand)
```
shrinking /nix/store/b0bxq2qnix0ggyqqfh3snpv07v1hnsbq-spoofer-1.3.2/bin/spoofer-cli
shrinking /nix/store/b0bxq2qnix0ggyqqfh3snpv07v1hnsbq-spoofer-1.3.2/bin/spoofer-scheduler
shrinking /nix/store/b0bxq2qnix0ggyqqfh3snpv07v1hnsbq-spoofer-1.3.2/bin/spoofer-prober
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b0bxq2qnix0ggyqqfh3snpv07v1hnsbq-spoofer-1.3.2/bin
patching script interpreter paths in /nix/store/b0bxq2qnix0ggyqqfh3snpv07v1hnsbq-spoofer-1.3.2
checking for references to /build in /nix/store/b0bxq2qnix0ggyqqfh3snpv07v1hnsbq-spoofer-1.3.2...
postPatchMkspecs
/nix/store/xyf2mli8qi7akx3dgr4pkj1z0856l2lq-spoofer-1.3.2
/nix/store/b0bxq2qnix0ggyqqfh3snpv07v1hnsbq-spoofer-1.3.2
```
