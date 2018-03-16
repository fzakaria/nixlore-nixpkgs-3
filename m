From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-desktop-schemas: 3.24.1 -> 3.28.0
Date: Fri, 16 Mar 2018 20:23:10 +0000
Message-ID: <37195.c373834317@nixpkgs.nixlore.dev>
In-Reply-To: <37195@nixpkgs.nixlore.dev>
References: <37195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37195#issuecomment-373834317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37195&attempt_id=295f1417-f84a-4afd-8746-6b5b217b276c)

Attempted: gsettings-desktop-schemas

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 gsettings-desktop-schemas.pc '/nix/store/ilp5jgszki1gg6gwrw4rq18a43l1k6r2-gsettings-desktop-schemas-3.28.0/share/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-gsettings-desktop-schemas-3.28.0.drv-0/gsettings-desktop-schemas-3.28.0'
make[1]: Leaving directory '/private/tmp/nix-build-gsettings-desktop-schemas-3.28.0.drv-0/gsettings-desktop-schemas-3.28.0'
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ilp5jgszki1gg6gwrw4rq18a43l1k6r2-gsettings-desktop-schemas-3.28.0/lib
patching script interpreter paths in /nix/store/ilp5jgszki1gg6gwrw4rq18a43l1k6r2-gsettings-desktop-schemas-3.28.0
/nix/store/ilp5jgszki1gg6gwrw4rq18a43l1k6r2-gsettings-desktop-schemas-3.28.0
```
