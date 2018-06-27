From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Wed, 27 Jun 2018 20:01:36 +0000
Message-ID: <42669.c400810589@nixpkgs.nixlore.dev>
In-Reply-To: <42669@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#issuecomment-400810589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42669&attempt_id=e345b1ee-831c-47a9-a906-edf35eb3aa96)

Attempted: xcbuild

Partial log (click to expand)
```
building '/nix/store/aagc2wppbsxg7bsjxxqbdfgzv97hhnw1-MacOSX.platform.drv'...
building '/nix/store/j4fbrvihslh5v9jwdl0f60jrs1j3cc6n-xcbuild-wrapper-0.1.2-pre.drv'...
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y22l4jf6bj44ly61kzr3dqwh02y92v2g-xcbuild-wrapper-0.1.2-pre
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y22l4jf6bj44ly61kzr3dqwh02y92v2g-xcbuild-wrapper-0.1.2-pre/bin
patching script interpreter paths in /nix/store/y22l4jf6bj44ly61kzr3dqwh02y92v2g-xcbuild-wrapper-0.1.2-pre
checking for references to /build in /nix/store/y22l4jf6bj44ly61kzr3dqwh02y92v2g-xcbuild-wrapper-0.1.2-pre...
/nix/store/y22l4jf6bj44ly61kzr3dqwh02y92v2g-xcbuild-wrapper-0.1.2-pre
```
