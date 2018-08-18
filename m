From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.6.2 -> 4.7
Date: Sat, 18 Aug 2018 07:38:32 +0000
Message-ID: <45186.c414039097@nixpkgs.nixlore.dev>
In-Reply-To: <45186@nixpkgs.nixlore.dev>
References: <45186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45186#issuecomment-414039097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45186&attempt_id=276ea6eb-d546-4b47-a308-0da1323a0b51)

Attempted: mercurialFull

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a4cy8p48ypk7zpamjbr3xpm8slcydpgy-python2.7-urllib3-1.23
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/a4cy8p48ypk7zpamjbr3xpm8slcydpgy-python2.7-urllib3-1.23/lib
patching script interpreter paths in /nix/store/a4cy8p48ypk7zpamjbr3xpm8slcydpgy-python2.7-urllib3-1.23
checking for references to /build in /nix/store/a4cy8p48ypk7zpamjbr3xpm8slcydpgy-python2.7-urllib3-1.23...
cannot build derivation '/nix/store/h13l9jlfs4xlc44n4yxa1d1v5hlbfan4-python2.7-dulwich-0.19.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2q2b9632kg0i76apd2b8826kg3i4ygcg-python2.7-hg-git-0.8.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1k8rbak9xygr1mfqav2pri9gsfa1yfa6-mercurial-4.7.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1k8rbak9xygr1mfqav2pri9gsfa1yfa6-mercurial-4.7.drv' failed
```
