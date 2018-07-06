From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanagerapplet: 1.8.10 -> 1.8.14
Date: Fri, 06 Jul 2018 17:17:02 +0000
Message-ID: <43123.c403095611@nixpkgs.nixlore.dev>
In-Reply-To: <43123@nixpkgs.nixlore.dev>
References: <43123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43123#issuecomment-403095611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43123&attempt_id=3125e7b5-f378-4470-ad1d-6840f9e951df)

Attempted: networkmanagerapplet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/a3v3m71kcaqs6956c5g1ss7falmp1h7w-network-manager-applet-1.8.14-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3v3m71kcaqs6956c5g1ss7falmp1h7w-network-manager-applet-1.8.14-dev/lib
patching script interpreter paths in /nix/store/a3v3m71kcaqs6956c5g1ss7falmp1h7w-network-manager-applet-1.8.14-dev
checking for references to /build in /nix/store/a3v3m71kcaqs6956c5g1ss7falmp1h7w-network-manager-applet-1.8.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/xis9pw22b82w58hvgvgzzgh7dixn1m3x-network-manager-applet-1.8.14-devdoc
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xis9pw22b82w58hvgvgzzgh7dixn1m3x-network-manager-applet-1.8.14-devdoc
checking for references to /build in /nix/store/xis9pw22b82w58hvgvgzzgh7dixn1m3x-network-manager-applet-1.8.14-devdoc...
/nix/store/mrc8qmvsm6ap9k2dym2112sy6bdbzsik-network-manager-applet-1.8.14
```
