From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpkali: 0.9 -> 1.1.1
Date: Wed, 28 Feb 2018 04:38:29 +0000
Message-ID: <36047.c369119299@nixpkgs.nixlore.dev>
In-Reply-To: <36047@nixpkgs.nixlore.dev>
References: <36047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36047#issuecomment-369119299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36047&attempt_id=efcf4789-f58f-47ea-b66f-cb9ca6b82481)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-tcpkali-1.1.1.drv-0/source'
make[1]: Leaving directory '/tmp/nix-build-tcpkali-1.1.1.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/651sa1wikygbqqvimg3a609n37isc78w-tcpkali-1.1.1
shrinking /nix/store/651sa1wikygbqqvimg3a609n37isc78w-tcpkali-1.1.1/bin/tcpkali
gzipping man pages under /nix/store/651sa1wikygbqqvimg3a609n37isc78w-tcpkali-1.1.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/651sa1wikygbqqvimg3a609n37isc78w-tcpkali-1.1.1/bin 
patching script interpreter paths in /nix/store/651sa1wikygbqqvimg3a609n37isc78w-tcpkali-1.1.1
checking for references to /tmp/nix-build-tcpkali-1.1.1.drv-0 in /nix/store/651sa1wikygbqqvimg3a609n37isc78w-tcpkali-1.1.1...
```
