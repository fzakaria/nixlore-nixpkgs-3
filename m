From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycaption: fix build
Date: Sat, 08 Sep 2018 09:15:46 +0000
Message-ID: <46356.c419625993@nixpkgs.nixlore.dev>
In-Reply-To: <46356@nixpkgs.nixlore.dev>
References: <46356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46356#issuecomment-419625993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46356&attempt_id=aa721a27-bb1f-418f-9832-21245823b760)

Attempted: python36Packages.pycaption

The following builds were skipped because they don't evaluate on x86_64-linux: gnomecaption

Partial log (click to expand)
```
Installing collected packages: pycaption
Successfully installed pycaption-1.0.1
/build/pycaption-1.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s9jgm7xk0q5gbvsznp92hbxp1nf88yjy-python3.6-pycaption-1.0.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s9jgm7xk0q5gbvsznp92hbxp1nf88yjy-python3.6-pycaption-1.0.1/lib
patching script interpreter paths in /nix/store/s9jgm7xk0q5gbvsznp92hbxp1nf88yjy-python3.6-pycaption-1.0.1
checking for references to /build in /nix/store/s9jgm7xk0q5gbvsznp92hbxp1nf88yjy-python3.6-pycaption-1.0.1...
/nix/store/s9jgm7xk0q5gbvsznp92hbxp1nf88yjy-python3.6-pycaption-1.0.1
```
