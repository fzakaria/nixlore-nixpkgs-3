From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.1 -> 1.44.2
Date: Fri, 18 May 2018 17:15:30 +0000
Message-ID: <40681.c390273770@nixpkgs.nixlore.dev>
In-Reply-To: <40681@nixpkgs.nixlore.dev>
References: <40681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40681#issuecomment-390273770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40681&attempt_id=f51da218-b0a0-434b-bd35-dea76a3520e6)

Attempted: e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rzb2x12ny6h64f08cdd9nyg9ipa4dqjp-e2fsprogs-1.44.2-man
gzipping man pages under /nix/store/rzb2x12ny6h64f08cdd9nyg9ipa4dqjp-e2fsprogs-1.44.2-man/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rzb2x12ny6h64f08cdd9nyg9ipa4dqjp-e2fsprogs-1.44.2-man
checking for references to /build in /nix/store/rzb2x12ny6h64f08cdd9nyg9ipa4dqjp-e2fsprogs-1.44.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/hwrmrhayvyral88zd28bwr1y49jbrpwi-e2fsprogs-1.44.2-info
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hwrmrhayvyral88zd28bwr1y49jbrpwi-e2fsprogs-1.44.2-info
checking for references to /build in /nix/store/hwrmrhayvyral88zd28bwr1y49jbrpwi-e2fsprogs-1.44.2-info...
/nix/store/axrxzvriz77a64wip6yhwwfcffr4bdk5-e2fsprogs-1.44.2-bin
```
