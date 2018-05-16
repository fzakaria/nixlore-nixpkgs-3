From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fac: 1.0.4 -> 1.1.0
Date: Wed, 16 May 2018 15:47:04 +0000
Message-ID: <40597.c389568033@nixpkgs.nixlore.dev>
In-Reply-To: <40597@nixpkgs.nixlore.dev>
References: <40597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40597#issuecomment-389568033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40597&attempt_id=9d51e007-69a9-4f59-af3e-1f6c0b61ce6b)

Attempted: fac

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/111aks9gxyrvkdqsg4wyakz6yh3yy1b6-fac-1.1.0/share': Directory not empty
gzipping man pages under /nix/store/6ckhv3yahf7bqdqzm9rx99wij11r1haf-fac-1.1.0-bin/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ckhv3yahf7bqdqzm9rx99wij11r1haf-fac-1.1.0-bin/bin
patching script interpreter paths in /nix/store/6ckhv3yahf7bqdqzm9rx99wij11r1haf-fac-1.1.0-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/111aks9gxyrvkdqsg4wyakz6yh3yy1b6-fac-1.1.0
/nix/store/111aks9gxyrvkdqsg4wyakz6yh3yy1b6-fac-1.1.0/share/go/src/github.com/mkchoi212/fac/assets/doc/convert-to-man: interpreter directive changed from "/bin/sh -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh -e"
/nix/store/111aks9gxyrvkdqsg4wyakz6yh3yy1b6-fac-1.1.0/share/go/src/github.com/mkchoi212/fac/fac-642a3ad/assets/doc/convert-to-man: interpreter directive changed from "/bin/sh -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh -e"
/nix/store/6ckhv3yahf7bqdqzm9rx99wij11r1haf-fac-1.1.0-bin
```
