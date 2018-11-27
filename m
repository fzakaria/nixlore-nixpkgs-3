From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Tue, 27 Nov 2018 15:54:42 +0000
Message-ID: <51080.c442110433@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-442110433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=6d8e5536-33e6-4af7-b700-b4c119a4c12f)

Attempted: python2.pkgs.astunparse, python3.pkgs.astunparse, python2.pkgs.nbval, python3.pkgs.nbval, python2.pkgs.multiset, python3.pkgs.multiset, python2.pkgs.matchpy, python3.pkgs.matchpy, python2.pkgs.hopcroftkarp, python3.pkgs.hopcroftkarp

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.uarray, python3.pkgs.uarray

Partial log (click to expand)
```
Successfully installed nbval-0.9.1
/build/nbval-0.9.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yfspwmvzi9y95347yg5dmkjh7p63n19n-python2.7-nbval-0.9.1
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yfspwmvzi9y95347yg5dmkjh7p63n19n-python2.7-nbval-0.9.1/lib
patching script interpreter paths in /nix/store/yfspwmvzi9y95347yg5dmkjh7p63n19n-python2.7-nbval-0.9.1
checking for references to /build in /nix/store/yfspwmvzi9y95347yg5dmkjh7p63n19n-python2.7-nbval-0.9.1...
pytestcachePhase
error: build of '/nix/store/v2wmvmvhwwc5r5165s6krqibkwvvsv7i-python2.7-matchpy-0.4.6.drv' failed
```
