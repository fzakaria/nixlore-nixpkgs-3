From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skhd: 0.0.12 -> 0.0.14
Date: Sun, 06 May 2018 13:00:43 +0000
Message-ID: <40014.c386877802@nixpkgs.nixlore.dev>
In-Reply-To: <40014@nixpkgs.nixlore.dev>
References: <40014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40014#issuecomment-386877802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40014&attempt_id=58b58d29-c747-4f43-b712-5e5447c8c30d)

Attempted: skhd

Partial log (click to expand)
```
installing
install flags: install SHELL=/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash BUILD_PATH=\$\(out\)/bin
rm -rf /nix/store/jzvysvc3fkdbvw9al5i6ikisg2jcnndf-skhd-0.0.14/bin
mkdir -p /nix/store/jzvysvc3fkdbvw9al5i6ikisg2jcnndf-skhd-0.0.14/bin
clang src/skhd.c -std=c99 -O3 -framework Carbon -o /nix/store/jzvysvc3fkdbvw9al5i6ikisg2jcnndf-skhd-0.0.14/bin/skhd
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jzvysvc3fkdbvw9al5i6ikisg2jcnndf-skhd-0.0.14/bin
patching script interpreter paths in /nix/store/jzvysvc3fkdbvw9al5i6ikisg2jcnndf-skhd-0.0.14
/nix/store/jzvysvc3fkdbvw9al5i6ikisg2jcnndf-skhd-0.0.14
```
