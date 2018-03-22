From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitRemoteGcrypt: 1.0.0 -> 1.0.3
Date: Thu, 22 Mar 2018 18:54:07 +0000
Message-ID: <37646.c375419554@nixpkgs.nixlore.dev>
In-Reply-To: <37646@nixpkgs.nixlore.dev>
References: <37646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37646#issuecomment-375419554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37646&attempt_id=b1194b1c-64e6-4df7-834c-d546f10d933f)

Attempted: gitAndTools.gitRemoteGcrypt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/26b1k118zy09v3nvfx4hrxnk4hj34qnv-git-remote-gcrypt-1.0.3/bin
patching script interpreter paths in /nix/store/26b1k118zy09v3nvfx4hrxnk4hj34qnv-git-remote-gcrypt-1.0.3
/nix/store/26b1k118zy09v3nvfx4hrxnk4hj34qnv-git-remote-gcrypt-1.0.3/bin/.git-remote-gcrypt-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/26b1k118zy09v3nvfx4hrxnk4hj34qnv-git-remote-gcrypt-1.0.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/7nlpmp77psm8079ipxszw22gybklgcfn-git-remote-gcrypt-1.0.3-man
gzipping man pages under /nix/store/7nlpmp77psm8079ipxszw22gybklgcfn-git-remote-gcrypt-1.0.3-man/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7nlpmp77psm8079ipxszw22gybklgcfn-git-remote-gcrypt-1.0.3-man
checking for references to /build in /nix/store/7nlpmp77psm8079ipxszw22gybklgcfn-git-remote-gcrypt-1.0.3-man...
/nix/store/26b1k118zy09v3nvfx4hrxnk4hj34qnv-git-remote-gcrypt-1.0.3
```
