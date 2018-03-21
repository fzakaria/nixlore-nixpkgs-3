From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exrdisplay: 2.2.0 -> 2.2.1
Date: Wed, 21 Mar 2018 06:27:01 +0000
Message-ID: <37536.c374843783@nixpkgs.nixlore.dev>
In-Reply-To: <37536@nixpkgs.nixlore.dev>
References: <37536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37536#issuecomment-374843783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37536&attempt_id=d599cf7e-eed0-4432-bb96-2185e6b68a06)

Attempted: exrdisplay

Partial log (click to expand)
```
make[2]: Leaving directory '/build/openexr_viewers-2.2.1'
make[1]: Leaving directory '/build/openexr_viewers-2.2.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kpbzkj0s48h5mvvsvprqfqpah2kispil-openexr_viewers-2.2.1
shrinking /nix/store/kpbzkj0s48h5mvvsvprqfqpah2kispil-openexr_viewers-2.2.1/bin/exrdisplay
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpbzkj0s48h5mvvsvprqfqpah2kispil-openexr_viewers-2.2.1/bin
patching script interpreter paths in /nix/store/kpbzkj0s48h5mvvsvprqfqpah2kispil-openexr_viewers-2.2.1
checking for references to /build in /nix/store/kpbzkj0s48h5mvvsvprqfqpah2kispil-openexr_viewers-2.2.1...
/nix/store/kpbzkj0s48h5mvvsvprqfqpah2kispil-openexr_viewers-2.2.1
```
