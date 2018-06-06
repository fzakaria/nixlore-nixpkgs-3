From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.18.0 -> 3.20.0
Date: Wed, 06 Jun 2018 07:21:23 +0000
Message-ID: <41534.c394967067@nixpkgs.nixlore.dev>
In-Reply-To: <41534@nixpkgs.nixlore.dev>
References: <41534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41534#issuecomment-394967067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41534&attempt_id=2e9d9748-b80c-4c4e-b018-6b0caf053d9e)

Attempted: mopidy-iris

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mfxjw2r9wjhhplrya6acmpk3bnizay1h-Mopidy-Iris-3.20.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mfxjw2r9wjhhplrya6acmpk3bnizay1h-Mopidy-Iris-3.20.0/lib
patching script interpreter paths in /nix/store/mfxjw2r9wjhhplrya6acmpk3bnizay1h-Mopidy-Iris-3.20.0
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
/nix/store/mfxjw2r9wjhhplrya6acmpk3bnizay1h-Mopidy-Iris-3.20.0/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/mfxjw2r9wjhhplrya6acmpk3bnizay1h-Mopidy-Iris-3.20.0...
/nix/store/mfxjw2r9wjhhplrya6acmpk3bnizay1h-Mopidy-Iris-3.20.0
```
