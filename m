From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmdbxx: change repo location
Date: Fri, 21 Sep 2018 10:28:17 +0000
Message-ID: <47109.c423487861@nixpkgs.nixlore.dev>
In-Reply-To: <47109@nixpkgs.nixlore.dev>
References: <47109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47109#issuecomment-423487861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47109&attempt_id=e15c7624-8127-4759-823f-f09c537f318b)

Attempted: lmdbxx

Partial log (click to expand)
```
installing
install flags: SHELL=/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
mkdir -p /nix/store/l2hxc60p4qvkwj5wbbmb19sr331bnycb-lmdbxx-0.9.14.0/include
install -c -m 644 lmdb++.h /nix/store/l2hxc60p4qvkwj5wbbmb19sr331bnycb-lmdbxx-0.9.14.0/include
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l2hxc60p4qvkwj5wbbmb19sr331bnycb-lmdbxx-0.9.14.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l2hxc60p4qvkwj5wbbmb19sr331bnycb-lmdbxx-0.9.14.0
checking for references to /build in /nix/store/l2hxc60p4qvkwj5wbbmb19sr331bnycb-lmdbxx-0.9.14.0...
/nix/store/l2hxc60p4qvkwj5wbbmb19sr331bnycb-lmdbxx-0.9.14.0
```
