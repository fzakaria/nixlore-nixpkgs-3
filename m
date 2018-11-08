From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tio: 1.31 -> 1.32
Date: Thu, 08 Nov 2018 20:36:53 +0000
Message-ID: <49939.c437146828@nixpkgs.nixlore.dev>
In-Reply-To: <49939@nixpkgs.nixlore.dev>
References: <49939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49939#issuecomment-437146828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49939&attempt_id=cb3bfa00-cfbd-4c82-b601-75dd65bb6f7d)

Attempted: tio

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2p89n1sn9x9mi3qmkkrsfxkhycilwc3p-tio-1.32
shrinking /nix/store/2p89n1sn9x9mi3qmkkrsfxkhycilwc3p-tio-1.32/bin/tio
gzipping man pages under /nix/store/2p89n1sn9x9mi3qmkkrsfxkhycilwc3p-tio-1.32/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2p89n1sn9x9mi3qmkkrsfxkhycilwc3p-tio-1.32/bin
patching script interpreter paths in /nix/store/2p89n1sn9x9mi3qmkkrsfxkhycilwc3p-tio-1.32
checking for references to /build in /nix/store/2p89n1sn9x9mi3qmkkrsfxkhycilwc3p-tio-1.32...
/nix/store/2p89n1sn9x9mi3qmkkrsfxkhycilwc3p-tio-1.32
```
