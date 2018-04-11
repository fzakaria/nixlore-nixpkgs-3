From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libais: 0.16 -> 0.17
Date: Wed, 11 Apr 2018 17:19:26 +0000
Message-ID: <37876.c380530030@nixpkgs.nixlore.dev>
In-Reply-To: <37876@nixpkgs.nixlore.dev>
References: <37876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37876#issuecomment-380530030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37876&attempt_id=1fee0c32-a9dc-4ec1-986e-df33dcce4ffd)

Attempted: python2.pkgs.libais, python3.pkgs.libais

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6igq6a8xgcsvpg63wfccbi5jn5pdy3px-python3.6-libais-0.17
shrinking /nix/store/6igq6a8xgcsvpg63wfccbi5jn5pdy3px-python3.6-libais-0.17/lib/python3.6/site-packages/_ais.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6igq6a8xgcsvpg63wfccbi5jn5pdy3px-python3.6-libais-0.17/lib  /nix/store/6igq6a8xgcsvpg63wfccbi5jn5pdy3px-python3.6-libais-0.17/bin
patching script interpreter paths in /nix/store/6igq6a8xgcsvpg63wfccbi5jn5pdy3px-python3.6-libais-0.17
checking for references to /tmp/nix-build-python3.6-libais-0.17.drv-0 in /nix/store/6igq6a8xgcsvpg63wfccbi5jn5pdy3px-python3.6-libais-0.17...
wrapping `/nix/store/6igq6a8xgcsvpg63wfccbi5jn5pdy3px-python3.6-libais-0.17/bin/aisdecode'...
wrapping `/nix/store/6igq6a8xgcsvpg63wfccbi5jn5pdy3px-python3.6-libais-0.17/bin/libais_stats'...
/nix/store/pvkh2nj9p39r6g1a0xg27ckgwgcgszgn-python2.7-libais-0.17
/nix/store/6igq6a8xgcsvpg63wfccbi5jn5pdy3px-python3.6-libais-0.17
```
