From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdds: 1.2.2 -> 1.3.1
Date: Thu, 22 Mar 2018 23:54:52 +0000
Message-ID: <37675.c375495286@nixpkgs.nixlore.dev>
In-Reply-To: <37675@nixpkgs.nixlore.dev>
References: <37675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37675#issuecomment-375495286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37675&attempt_id=a21736b7-18d5-4853-b36f-fdd369d2402c)

Attempted: mdds

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 misc/mdds-1.2.pc '/nix/store/xyb0h4dz7h5gva33fh4flmv8sx0y96fi-mdds-1.3.1/share/pkgconfig'
make[2]: Leaving directory '/build/mdds-1.3.1'
make[1]: Leaving directory '/build/mdds-1.3.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xyb0h4dz7h5gva33fh4flmv8sx0y96fi-mdds-1.3.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyb0h4dz7h5gva33fh4flmv8sx0y96fi-mdds-1.3.1/lib
patching script interpreter paths in /nix/store/xyb0h4dz7h5gva33fh4flmv8sx0y96fi-mdds-1.3.1
checking for references to /build in /nix/store/xyb0h4dz7h5gva33fh4flmv8sx0y96fi-mdds-1.3.1...
/nix/store/xyb0h4dz7h5gva33fh4flmv8sx0y96fi-mdds-1.3.1
```
