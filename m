From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.jool: 3.5.7 -> unstable-20180706
Date: Mon, 24 Sep 2018 18:24:57 +0000
Message-ID: <47284.c424076008@nixpkgs.nixlore.dev>
In-Reply-To: <47284@nixpkgs.nixlore.dev>
References: <47284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47284#issuecomment-424076008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47284&attempt_id=8e1c904e-b373-4a37-8bd4-91bd9fec71d4)

Attempted: linuxPackages_4_9.jool

Partial log (click to expand)
```
make[2]: Leaving directory '/nix/store/5ha79vvbbk2g6ff5hjfjpw48fxhk0hfr-linux-4.9.128-dev/lib/modules/4.9.128/build'
make[1]: Leaving directory '/build/source/mod/stateful'
make: Leaving directory '/build/source/mod'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3ndczdizsn959i3hsshgjzfx6xix9qz9-jool-unstable-20180706-4.9.128
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ndczdizsn959i3hsshgjzfx6xix9qz9-jool-unstable-20180706-4.9.128/lib
patching script interpreter paths in /nix/store/3ndczdizsn959i3hsshgjzfx6xix9qz9-jool-unstable-20180706-4.9.128
checking for references to /build in /nix/store/3ndczdizsn959i3hsshgjzfx6xix9qz9-jool-unstable-20180706-4.9.128...
/nix/store/3ndczdizsn959i3hsshgjzfx6xix9qz9-jool-unstable-20180706-4.9.128
```
