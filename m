From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgcrypt: fix bad locking behavior introduced in update
Date: Mon, 18 Jun 2018 00:40:25 +0000
Message-ID: <42150.c397917663@nixpkgs.nixlore.dev>
In-Reply-To: <42150@nixpkgs.nixlore.dev>
References: <42150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42150#issuecomment-397917663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42150&attempt_id=ed5187ac-1a1c-4661-a7b5-731ac8f4aecd)

Attempted: libgcrypt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/l2rri4wwy4g8vwfwfnf73gscvyb7jyqg-libgcrypt-1.8.3/lib
patching script interpreter paths in /nix/store/l2rri4wwy4g8vwfwfnf73gscvyb7jyqg-libgcrypt-1.8.3
gzipping man pages under /nix/store/a71qax0p72vvgl93ir7421qcy9056jpf-libgcrypt-1.8.3-dev/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a71qax0p72vvgl93ir7421qcy9056jpf-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/a71qax0p72vvgl93ir7421qcy9056jpf-libgcrypt-1.8.3-dev
/nix/store/a71qax0p72vvgl93ir7421qcy9056jpf-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/aixxw7jkfy6j72lkc526hgdmfc7r6da7-libgcrypt-1.8.3-info
/nix/store/l2rri4wwy4g8vwfwfnf73gscvyb7jyqg-libgcrypt-1.8.3
```
