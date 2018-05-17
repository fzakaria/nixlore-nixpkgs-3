From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.9.1 -> 1.9.7
Date: Thu, 17 May 2018 15:39:02 +0000
Message-ID: <40512.c389911326@nixpkgs.nixlore.dev>
In-Reply-To: <40512@nixpkgs.nixlore.dev>
References: <40512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40512#issuecomment-389911326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40512&attempt_id=43c71740-c13c-4b0e-88e2-e85643cc60aa)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xv43nfpa0hd5faxsg0z096bcs4adrpsl-kubernetes-1.9.7/bin
patching script interpreter paths in /nix/store/xv43nfpa0hd5faxsg0z096bcs4adrpsl-kubernetes-1.9.7
gzipping man pages under /nix/store/00sqd1iham82a1y8x0yk5fddww748g7c-kubernetes-1.9.7-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/00sqd1iham82a1y8x0yk5fddww748g7c-kubernetes-1.9.7-man
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k0v2qcymbh70dnfh9yhxwi8r39jhw9nq-kubernetes-1.9.7-pause/bin
patching script interpreter paths in /nix/store/k0v2qcymbh70dnfh9yhxwi8r39jhw9nq-kubernetes-1.9.7-pause
/nix/store/xv43nfpa0hd5faxsg0z096bcs4adrpsl-kubernetes-1.9.7
```
