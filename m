From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: 0.4.0 -> 0.4.1
Date: Thu, 30 Aug 2018 09:48:03 +0000
Message-ID: <45773.c417260049@nixpkgs.nixlore.dev>
In-Reply-To: <45773@nixpkgs.nixlore.dev>
References: <45773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45773#issuecomment-417260049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45773&attempt_id=2007681d-08a3-42ce-a792-2605508dfacc)

Attempted: python36Packages.pytorch, python27Packages.pytorch, python36Packages.torchvision, python27Packages.torchvision

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p7h7qkamlq569kmjfzjhakg3xdkvqpb2-python2.7-torchvision-0.2.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7h7qkamlq569kmjfzjhakg3xdkvqpb2-python2.7-torchvision-0.2.1/lib
patching script interpreter paths in /nix/store/p7h7qkamlq569kmjfzjhakg3xdkvqpb2-python2.7-torchvision-0.2.1
checking for references to /build in /nix/store/p7h7qkamlq569kmjfzjhakg3xdkvqpb2-python2.7-torchvision-0.2.1...
/nix/store/40b1cv0g4dm91ykgnq7q84a3a60wlk1x-python3.6-pytorch-0.4.1
/nix/store/dwfzvd2lw5ph9w1knkywg7sq0cqqbbc1-python2.7-pytorch-0.4.1
/nix/store/6mhbdy7ds5jjjqj2mjqbxpyh0p8vqg8k-python3.6-torchvision-0.2.1
/nix/store/p7h7qkamlq569kmjfzjhakg3xdkvqpb2-python2.7-torchvision-0.2.1
```
