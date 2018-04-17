From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.6.3 -> 6.6.5
Date: Tue, 17 Apr 2018 12:30:02 +0000
Message-ID: <39064.c381974862@nixpkgs.nixlore.dev>
In-Reply-To: <39064@nixpkgs.nixlore.dev>
References: <39064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39064#issuecomment-381974862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39064&attempt_id=e4d91c9a-e668-4503-8434-a9b836ccf16a)

Attempted: frostwire-bin

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z67iv7w3i4zsn9187laac86yjgzna107-frostwire-6.6.5/bin
patching script interpreter paths in /nix/store/z67iv7w3i4zsn9187laac86yjgzna107-frostwire-6.6.5
/nix/store/z67iv7w3i4zsn9187laac86yjgzna107-frostwire-6.6.5/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/z67iv7w3i4zsn9187laac86yjgzna107-frostwire-6.6.5
```
