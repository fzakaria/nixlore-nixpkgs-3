From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectral-cube: init at 0.4.2
Date: Mon, 28 May 2018 11:55:00 +0000
Message-ID: <41168.c392507127@nixpkgs.nixlore.dev>
In-Reply-To: <41168@nixpkgs.nixlore.dev>
References: <41168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41168#issuecomment-392507127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41168&attempt_id=c52c4732-e0aa-4bdd-8798-ff699d79227a)

Attempted: python3.pkgs.spectral-cube

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.spectral-cube, python2.pkgs.radio_cube, python3.pkgs.radio_cube

Partial log (click to expand)
```
Installing collected packages: spectral-cube
Successfully installed spectral-cube-0.4.3
/build/spectral-cube-0.4.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rgf5a54c7n6xzdx475djfw6vl8izxdqa-python3.6-spectral-cube-0.4.3
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgf5a54c7n6xzdx475djfw6vl8izxdqa-python3.6-spectral-cube-0.4.3/lib
patching script interpreter paths in /nix/store/rgf5a54c7n6xzdx475djfw6vl8izxdqa-python3.6-spectral-cube-0.4.3
checking for references to /build in /nix/store/rgf5a54c7n6xzdx475djfw6vl8izxdqa-python3.6-spectral-cube-0.4.3...
/nix/store/rgf5a54c7n6xzdx475djfw6vl8izxdqa-python3.6-spectral-cube-0.4.3
```
