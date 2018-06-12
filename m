From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynisher: init at 0.4.2
Date: Tue, 12 Jun 2018 09:57:51 +0000
Message-ID: <41837.c396534936@nixpkgs.nixlore.dev>
In-Reply-To: <41837@nixpkgs.nixlore.dev>
References: <41837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41837#issuecomment-396534936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41837&attempt_id=1fbb77af-aa66-41dd-bd21-5d0707cedb6c)

Attempted: python2.pkgs.pynisher, python3.pkgs.pynisher

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/v5bfkkffkrgq7x7g2iw9856aw8jymgb2-python2.7-pynisher-0.4.2/lib
Successfully installed pynisher-0.4.2
patching script interpreter paths in /nix/store/v5bfkkffkrgq7x7g2iw9856aw8jymgb2-python2.7-pynisher-0.4.2
/private/tmp/nix-build-python3.6-pynisher-0.4.2.drv-0/pynisher-0.4.2
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xa7wrmszc329imvh0rrqkdma1h2qlawz-python3.6-pynisher-0.4.2/lib
patching script interpreter paths in /nix/store/xa7wrmszc329imvh0rrqkdma1h2qlawz-python3.6-pynisher-0.4.2
/nix/store/v5bfkkffkrgq7x7g2iw9856aw8jymgb2-python2.7-pynisher-0.4.2
/nix/store/xa7wrmszc329imvh0rrqkdma1h2qlawz-python3.6-pynisher-0.4.2
```
