From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pytest-fixture-config: disable tests
Date: Tue, 04 Sep 2018 19:24:05 +0000
Message-ID: <46021.c418487835@nixpkgs.nixlore.dev>
In-Reply-To: <46021@nixpkgs.nixlore.dev>
References: <46021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46021#issuecomment-418487835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46021&attempt_id=fb9dcb6b-7438-4537-ab4f-e29477bf75e5)

Attempted: python27Packages.pytest-fixture-config, python36Packages.pytest-fixture-config

Partial log (click to expand)
```
Successfully installed pytest-fixture-config-1.3.0
/build/pytest-fixture-config-1.3.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6pprfac4c46jvnd8z956jlvm9dm3z85x-python3.6-pytest-fixture-config-1.3.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6pprfac4c46jvnd8z956jlvm9dm3z85x-python3.6-pytest-fixture-config-1.3.0/lib
patching script interpreter paths in /nix/store/6pprfac4c46jvnd8z956jlvm9dm3z85x-python3.6-pytest-fixture-config-1.3.0
checking for references to /build in /nix/store/6pprfac4c46jvnd8z956jlvm9dm3z85x-python3.6-pytest-fixture-config-1.3.0...
/nix/store/zvvljrlsb659k67zwh8vdv1c9a5fbb2p-python2.7-pytest-fixture-config-1.3.0
/nix/store/6pprfac4c46jvnd8z956jlvm9dm3z85x-python3.6-pytest-fixture-config-1.3.0
```
