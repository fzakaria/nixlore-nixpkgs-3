From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bitstring: 2.1.1 -> 3.0.0
Date: Sat, 12 May 2018 22:51:53 +0000
Message-ID: <40034.c388588762@nixpkgs.nixlore.dev>
In-Reply-To: <40034@nixpkgs.nixlore.dev>
References: <40034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40034#issuecomment-388588762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40034&attempt_id=06aafd61-f35a-40b0-8631-dee7ed6c3271)

Attempted: libbap, python27Packages.bap, python36Packages.bap

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p05b8p9p9590msap6vm3aim01zifh6zd-python3.6-bap-1.3.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p05b8p9p9590msap6vm3aim01zifh6zd-python3.6-bap-1.3.1/lib
patching script interpreter paths in /nix/store/p05b8p9p9590msap6vm3aim01zifh6zd-python3.6-bap-1.3.1
checking for references to /build in /nix/store/p05b8p9p9590msap6vm3aim01zifh6zd-python3.6-bap-1.3.1...
/nix/store/18sn3jzb9m2qwk2cjy6sw3wvb4cxb0m0-libbap-master-2018-03-01
/nix/store/jlahqrdzr97d6wsszrw6i6z36l5i6npx-python2.7-bap-1.3.1
/nix/store/p05b8p9p9590msap6vm3aim01zifh6zd-python3.6-bap-1.3.1
```
