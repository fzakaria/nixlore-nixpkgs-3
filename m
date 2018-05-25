From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo: 0.2 -> 0.4
Date: Fri, 25 May 2018 12:20:20 +0000
Message-ID: <40697.c392038168@nixpkgs.nixlore.dev>
In-Reply-To: <40697@nixpkgs.nixlore.dev>
References: <40697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40697#issuecomment-392038168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40697&attempt_id=25c9d88f-9649-4bf7-ac92-c8b51bfc4109)

Attempted: memo

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/ld6mmqk6np77yfsiskfjsqh7x7jvaqv1-memo-0.4/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ld6mmqk6np77yfsiskfjsqh7x7jvaqv1-memo-0.4/bin
patching script interpreter paths in /nix/store/ld6mmqk6np77yfsiskfjsqh7x7jvaqv1-memo-0.4
/nix/store/ld6mmqk6np77yfsiskfjsqh7x7jvaqv1-memo-0.4/bin/memo: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/ld6mmqk6np77yfsiskfjsqh7x7jvaqv1-memo-0.4
```
