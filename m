From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.10.0 -> 3.11.0
Date: Wed, 28 Mar 2018 15:19:18 +0000
Message-ID: <38003.c376925360@nixpkgs.nixlore.dev>
In-Reply-To: <38003@nixpkgs.nixlore.dev>
References: <38003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38003#issuecomment-376925360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38003&attempt_id=06284ae8-885b-4d63-b38e-fd9d714bdc34)

Attempted: facter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/azfbahp02g1xs110kvk4j281biimil8d-facter-3.11.0
shrinking /nix/store/azfbahp02g1xs110kvk4j281biimil8d-facter-3.11.0/bin/facter
shrinking /nix/store/azfbahp02g1xs110kvk4j281biimil8d-facter-3.11.0/lib/libfacter.so.3.11.0
gzipping man pages under /nix/store/azfbahp02g1xs110kvk4j281biimil8d-facter-3.11.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/azfbahp02g1xs110kvk4j281biimil8d-facter-3.11.0/lib  /nix/store/azfbahp02g1xs110kvk4j281biimil8d-facter-3.11.0/bin
patching script interpreter paths in /nix/store/azfbahp02g1xs110kvk4j281biimil8d-facter-3.11.0
checking for references to /build in /nix/store/azfbahp02g1xs110kvk4j281biimil8d-facter-3.11.0...
/nix/store/azfbahp02g1xs110kvk4j281biimil8d-facter-3.11.0
```
