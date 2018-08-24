From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libkeepass: init at 0.3.0
Date: Fri, 24 Aug 2018 07:49:13 +0000
Message-ID: <45528.c415681121@nixpkgs.nixlore.dev>
In-Reply-To: <45528@nixpkgs.nixlore.dev>
References: <45528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45528#issuecomment-415681121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45528&attempt_id=ddbff5aa-bcb0-4548-9011-9b48437514df)

Attempted: python2.pkgs.libkeepass, python3.pkgs.libkeepass

Partial log (click to expand)
```
Successfully installed libkeepass-0.3.0
/build/libkeepass-0.3.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/14jkhfrhq2m38xc8v3csms18sgri82m4-python3.6-libkeepass-0.3.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/14jkhfrhq2m38xc8v3csms18sgri82m4-python3.6-libkeepass-0.3.0/lib
patching script interpreter paths in /nix/store/14jkhfrhq2m38xc8v3csms18sgri82m4-python3.6-libkeepass-0.3.0
checking for references to /build in /nix/store/14jkhfrhq2m38xc8v3csms18sgri82m4-python3.6-libkeepass-0.3.0...
/nix/store/c7pxyhgx7kgzsjbznnk2av58gl44bqga-python2.7-libkeepass-0.3.0
/nix/store/14jkhfrhq2m38xc8v3csms18sgri82m4-python3.6-libkeepass-0.3.0
```
