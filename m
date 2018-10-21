From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mass rebuild complicated cleanups
Date: Sun, 21 Oct 2018 18:48:07 +0000
Message-ID: <48721.c431693694@nixpkgs.nixlore.dev>
In-Reply-To: <48721@nixpkgs.nixlore.dev>
References: <48721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48721#issuecomment-431693694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48721&attempt_id=f5b4227c-a7fe-4d09-9e57-a6cfa3f917b4)

Attempted: llvm_5

Partial log (click to expand)
```
these paths will be fetched (37.43 MiB download, 216.54 MiB unpacked):
  /nix/store/8icl1pw8j94ybchwkb5lb89saklxg601-llvm-5.0.2
  /nix/store/cavwdv9nz27nj81q1v870dl8sbng3djq-llvm-5.0.2-lib
copying path '/nix/store/cavwdv9nz27nj81q1v870dl8sbng3djq-llvm-5.0.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/8icl1pw8j94ybchwkb5lb89saklxg601-llvm-5.0.2' from 'https://cache.nixos.org'...
/nix/store/8icl1pw8j94ybchwkb5lb89saklxg601-llvm-5.0.2
```
