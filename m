From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-top: init at 0.1.0 -> 0.2.0
Date: Mon, 30 Jul 2018 09:16:17 +0000
Message-ID: <44209.c408799964@nixpkgs.nixlore.dev>
In-Reply-To: <44209@nixpkgs.nixlore.dev>
References: <44209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44209#issuecomment-408799964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44209&attempt_id=3c5823dd-da7b-4715-8837-fe76a7f22468)

Attempted: nix-top

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g8pm9y95rflh6gs8wgvbcm06y75fkzhq-nix-top-0.2.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g8pm9y95rflh6gs8wgvbcm06y75fkzhq-nix-top-0.2.0/libexec  /nix/store/g8pm9y95rflh6gs8wgvbcm06y75fkzhq-nix-top-0.2.0/bin
patching script interpreter paths in /nix/store/g8pm9y95rflh6gs8wgvbcm06y75fkzhq-nix-top-0.2.0
/nix/store/g8pm9y95rflh6gs8wgvbcm06y75fkzhq-nix-top-0.2.0/bin/.nix-top-wrapped: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/qzixvnzdq18g3jmc9yb1jk25bc9z8q91-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/g8pm9y95rflh6gs8wgvbcm06y75fkzhq-nix-top-0.2.0...
/nix/store/g8pm9y95rflh6gs8wgvbcm06y75fkzhq-nix-top-0.2.0
```
