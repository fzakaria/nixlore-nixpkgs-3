From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mass rebuild complicated cleanups
Date: Fri, 19 Oct 2018 19:06:50 +0000
Message-ID: <48721.c431466801@nixpkgs.nixlore.dev>
In-Reply-To: <48721@nixpkgs.nixlore.dev>
References: <48721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48721#issuecomment-431466801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48721&attempt_id=49c7dc42-c8dc-41c7-89d2-32135da4e5da)

Attempted: llvm_5, stdenv

Partial log (click to expand)
```
these paths will be fetched (37.43 MiB download, 216.54 MiB unpacked):
  /nix/store/3drlhmj7fvl8sfa9np6nb8axk28p3419-llvm-5.0.2-lib
  /nix/store/9vy4mcydwrdxsybiwrfb9r1yc5j7m7i8-llvm-5.0.2
copying path '/nix/store/3drlhmj7fvl8sfa9np6nb8axk28p3419-llvm-5.0.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/9vy4mcydwrdxsybiwrfb9r1yc5j7m7i8-llvm-5.0.2' from 'https://cache.nixos.org'...
/nix/store/9vy4mcydwrdxsybiwrfb9r1yc5j7m7i8-llvm-5.0.2
/nix/store/9pifap75pkb9ifmdqh0irn8wgc3q38s6-stdenv-linux
```
