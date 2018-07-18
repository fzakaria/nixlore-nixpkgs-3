From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo: 0.9.5 -> 0.9.6
Date: Wed, 18 Jul 2018 16:27:28 +0000
Message-ID: <43744.c405992716@nixpkgs.nixlore.dev>
In-Reply-To: <43744@nixpkgs.nixlore.dev>
References: <43744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43744#issuecomment-405992716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43744&attempt_id=1e1b3563-03f4-4bfd-9705-9cddbf6897d0)

Attempted: podofo

Partial log (click to expand)
```
shrinking /nix/store/dphaipyn9akjddyfy00flivhpcjxsrpl-podofo-0.9.6/bin/podofocountpages
shrinking /nix/store/dphaipyn9akjddyfy00flivhpcjxsrpl-podofo-0.9.6/bin/podofocolor
shrinking /nix/store/dphaipyn9akjddyfy00flivhpcjxsrpl-podofo-0.9.6/bin/podofobox
shrinking /nix/store/dphaipyn9akjddyfy00flivhpcjxsrpl-podofo-0.9.6/lib/libpodofo.so.0.9.6
gzipping man pages under /nix/store/dphaipyn9akjddyfy00flivhpcjxsrpl-podofo-0.9.6/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dphaipyn9akjddyfy00flivhpcjxsrpl-podofo-0.9.6/lib  /nix/store/dphaipyn9akjddyfy00flivhpcjxsrpl-podofo-0.9.6/bin
patching script interpreter paths in /nix/store/dphaipyn9akjddyfy00flivhpcjxsrpl-podofo-0.9.6
checking for references to /build in /nix/store/dphaipyn9akjddyfy00flivhpcjxsrpl-podofo-0.9.6...
/nix/store/dphaipyn9akjddyfy00flivhpcjxsrpl-podofo-0.9.6
```
