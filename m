From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.20.0 -> 3.21.1
Date: Thu, 14 Jun 2018 09:05:08 +0000
Message-ID: <41982.c397225375@nixpkgs.nixlore.dev>
In-Reply-To: <41982@nixpkgs.nixlore.dev>
References: <41982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41982#issuecomment-397225375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41982&attempt_id=e05b9b39-c63e-441c-ae27-d8353a7fcb99)

Attempted: mopidy-iris

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nk108mwh2w3f1mr3s3xxszjsq2yl73wz-Mopidy-Iris-3.21.1
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nk108mwh2w3f1mr3s3xxszjsq2yl73wz-Mopidy-Iris-3.21.1/lib
patching script interpreter paths in /nix/store/nk108mwh2w3f1mr3s3xxszjsq2yl73wz-Mopidy-Iris-3.21.1
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
/nix/store/nk108mwh2w3f1mr3s3xxszjsq2yl73wz-Mopidy-Iris-3.21.1/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/nk108mwh2w3f1mr3s3xxszjsq2yl73wz-Mopidy-Iris-3.21.1...
/nix/store/nk108mwh2w3f1mr3s3xxszjsq2yl73wz-Mopidy-Iris-3.21.1
```
