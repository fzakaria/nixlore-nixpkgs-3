From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgmanage 10.1.1
Date: Sun, 25 Mar 2018 13:29:50 +0000
Message-ID: <36452.c375970645@nixpkgs.nixlore.dev>
In-Reply-To: <36452@nixpkgs.nixlore.dev>
References: <36452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36452#issuecomment-375970645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36452&attempt_id=3a2750ab-0d5e-4cc9-9664-c22e1fed93ff)

Attempted: pgmanage

Partial log (click to expand)
```
install man/man1/pgmanage.1 //nix/store/b7f128fj5i36a35img0r4ly5lxmba5qs-pgmanage-10.1.1/share/man/man1/pgmanage.1

Installation Successful
post-installation fixup
gzipping man pages under /nix/store/b7f128fj5i36a35img0r4ly5lxmba5qs-pgmanage-10.1.1/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7f128fj5i36a35img0r4ly5lxmba5qs-pgmanage-10.1.1/sbin
patching script interpreter paths in /nix/store/b7f128fj5i36a35img0r4ly5lxmba5qs-pgmanage-10.1.1
moving /nix/store/b7f128fj5i36a35img0r4ly5lxmba5qs-pgmanage-10.1.1/sbin/* to /nix/store/b7f128fj5i36a35img0r4ly5lxmba5qs-pgmanage-10.1.1/bin
/nix/store/b7f128fj5i36a35img0r4ly5lxmba5qs-pgmanage-10.1.1
```
