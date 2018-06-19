From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasso: 2.5.1 -> 2.6.0
Date: Tue, 19 Jun 2018 17:52:29 +0000
Message-ID: <42252.c398487994@nixpkgs.nixlore.dev>
In-Reply-To: <42252@nixpkgs.nixlore.dev>
References: <42252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42252#issuecomment-398487994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42252&attempt_id=97518976-5446-4344-b179-c1c1dbf64f2b)

Attempted: lasso

Partial log (click to expand)
```
make[1]: Leaving directory '/build/lasso-2.6.0'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9s82crrk82fdpxkawdyxqang59vps7xf-lasso-2.6.0
shrinking /nix/store/9s82crrk82fdpxkawdyxqang59vps7xf-lasso-2.6.0/lib/liblasso.so.3.13.0
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9s82crrk82fdpxkawdyxqang59vps7xf-lasso-2.6.0/lib
patching script interpreter paths in /nix/store/9s82crrk82fdpxkawdyxqang59vps7xf-lasso-2.6.0
checking for references to /build in /nix/store/9s82crrk82fdpxkawdyxqang59vps7xf-lasso-2.6.0...
/nix/store/9s82crrk82fdpxkawdyxqang59vps7xf-lasso-2.6.0
```
