From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.14.1 -> 4.14.2
Date: Fri, 24 Aug 2018 03:03:46 +0000
Message-ID: <45535.c415636978@nixpkgs.nixlore.dev>
In-Reply-To: <45535@nixpkgs.nixlore.dev>
References: <45535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45535#issuecomment-415636978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45535&attempt_id=50994198-8e3b-4756-b4fa-07e125900abc)

Attempted: python27Packages.rpm

Partial log (click to expand)
```
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/zqag8ppixig6xp86d3ggqa9c3mjv5k2l-rpm-4.14.2-dev/lib
patching script interpreter paths in /nix/store/zqag8ppixig6xp86d3ggqa9c3mjv5k2l-rpm-4.14.2-dev
checking for references to /build in /nix/store/zqag8ppixig6xp86d3ggqa9c3mjv5k2l-rpm-4.14.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/40byxc4418al413wp2q8vs4nsrr6fkdy-rpm-4.14.2-man
gzipping man pages under /nix/store/40byxc4418al413wp2q8vs4nsrr6fkdy-rpm-4.14.2-man/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/40byxc4418al413wp2q8vs4nsrr6fkdy-rpm-4.14.2-man
checking for references to /build in /nix/store/40byxc4418al413wp2q8vs4nsrr6fkdy-rpm-4.14.2-man...
/nix/store/bx7p377hdbc73vmapxs0lzbkzjl2gnzp-rpm-4.14.2
```
