From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwipe: init at 0.24
Date: Fri, 08 Jun 2018 09:39:08 +0000
Message-ID: <41664.c395708309@nixpkgs.nixlore.dev>
In-Reply-To: <41664@nixpkgs.nixlore.dev>
References: <41664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41664#issuecomment-395708309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41664&attempt_id=10926f9a-a036-40cc-b02e-495882b8daac)

Attempted: nwipe

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s2jy115b95ddz1j1ibnncclw93v9ikrn-nwipe-0.24
shrinking /nix/store/s2jy115b95ddz1j1ibnncclw93v9ikrn-nwipe-0.24/bin/nwipe
gzipping man pages under /nix/store/s2jy115b95ddz1j1ibnncclw93v9ikrn-nwipe-0.24/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s2jy115b95ddz1j1ibnncclw93v9ikrn-nwipe-0.24/bin
patching script interpreter paths in /nix/store/s2jy115b95ddz1j1ibnncclw93v9ikrn-nwipe-0.24
checking for references to /build in /nix/store/s2jy115b95ddz1j1ibnncclw93v9ikrn-nwipe-0.24...
/nix/store/s2jy115b95ddz1j1ibnncclw93v9ikrn-nwipe-0.24
```
