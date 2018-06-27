From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.rpy2: fix python2 compatibility
Date: Wed, 27 Jun 2018 07:45:29 +0000
Message-ID: <42634.c400575572@nixpkgs.nixlore.dev>
In-Reply-To: <42634@nixpkgs.nixlore.dev>
References: <42634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42634#issuecomment-400575572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42634&attempt_id=064ddecf-a8bb-4c0c-b24e-8708ba631027)

Attempted: python27Packages.rpy2, python36Packages.rpy2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v6cmaqibkcza3jvbbwil8v3akys5jhrn-python2.7-rpy2-2.8.6
shrinking /nix/store/v6cmaqibkcza3jvbbwil8v3akys5jhrn-python2.7-rpy2-2.8.6/lib/python2.7/site-packages/rpy2/rinterface/_rpy_device.so
shrinking /nix/store/v6cmaqibkcza3jvbbwil8v3akys5jhrn-python2.7-rpy2-2.8.6/lib/python2.7/site-packages/rpy2/rinterface/_rinterface.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6cmaqibkcza3jvbbwil8v3akys5jhrn-python2.7-rpy2-2.8.6/lib
patching script interpreter paths in /nix/store/v6cmaqibkcza3jvbbwil8v3akys5jhrn-python2.7-rpy2-2.8.6
checking for references to /build in /nix/store/v6cmaqibkcza3jvbbwil8v3akys5jhrn-python2.7-rpy2-2.8.6...
/nix/store/v6cmaqibkcza3jvbbwil8v3akys5jhrn-python2.7-rpy2-2.8.6
/nix/store/5r9k321bdsvbf7wdl209n1a5hq6b3ddl-python3.6-rpy2-2.9.3
```
