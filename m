From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx: 1.7.9 -> 1.8.2
Date: Tue, 23 Oct 2018 17:58:06 +0000
Message-ID: <48841.c432353861@nixpkgs.nixlore.dev>
In-Reply-To: <48841@nixpkgs.nixlore.dev>
References: <48841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48841#issuecomment-432353861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48841&attempt_id=d6cd55c5-7a58-46fd-8e50-efc4661088a0)

Attempted: python27Packages.sphinx, python36Packages.sphinx

Partial log (click to expand)
```
cannot build derivation '/nix/store/7fnlw0nvkjdb0pyxv83wgm7kdcd1km05-python3.6-Sphinx-1.8.1.drv': 1 dependencies couldn't be built
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6fdq9rjpdkjg8a0vvr0877xfcplp4vq-python2.7-Sphinx-1.8.1/lib  /nix/store/f6fdq9rjpdkjg8a0vvr0877xfcplp4vq-python2.7-Sphinx-1.8.1/bin
patching script interpreter paths in /nix/store/f6fdq9rjpdkjg8a0vvr0877xfcplp4vq-python2.7-Sphinx-1.8.1
checking for references to /build in /nix/store/f6fdq9rjpdkjg8a0vvr0877xfcplp4vq-python2.7-Sphinx-1.8.1...
wrapping `/nix/store/f6fdq9rjpdkjg8a0vvr0877xfcplp4vq-python2.7-Sphinx-1.8.1/bin/sphinx-build'...
wrapping `/nix/store/f6fdq9rjpdkjg8a0vvr0877xfcplp4vq-python2.7-Sphinx-1.8.1/bin/sphinx-autogen'...
wrapping `/nix/store/f6fdq9rjpdkjg8a0vvr0877xfcplp4vq-python2.7-Sphinx-1.8.1/bin/sphinx-apidoc'...
wrapping `/nix/store/f6fdq9rjpdkjg8a0vvr0877xfcplp4vq-python2.7-Sphinx-1.8.1/bin/sphinx-quickstart'...
error: build of '/nix/store/7fnlw0nvkjdb0pyxv83wgm7kdcd1km05-python3.6-Sphinx-1.8.1.drv' failed
```
