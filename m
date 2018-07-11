From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cysignals: 1.7.1 -> 1.7.2
Date: Wed, 11 Jul 2018 20:23:31 +0000
Message-ID: <43382.c404298170@nixpkgs.nixlore.dev>
In-Reply-To: <43382@nixpkgs.nixlore.dev>
References: <43382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43382#issuecomment-404298170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43382&attempt_id=e59ef119-fa02-4a8e-bef3-c341407966a1)

Attempted: python36Packages.cysignals, python27Packages.cysignals

Partial log (click to expand)
```
shrinking /nix/store/p9dsyfc1h2lkrd4ml1kskfgv311dyyir-python3.6-cysignals-1.7.2/lib/python3.6/site-packages/cysignals/alarm.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/p9dsyfc1h2lkrd4ml1kskfgv311dyyir-python3.6-cysignals-1.7.2/lib/python3.6/site-packages/cysignals/pysignals.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/p9dsyfc1h2lkrd4ml1kskfgv311dyyir-python3.6-cysignals-1.7.2/lib/python3.6/site-packages/cysignals/tests.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p9dsyfc1h2lkrd4ml1kskfgv311dyyir-python3.6-cysignals-1.7.2/lib  /nix/store/p9dsyfc1h2lkrd4ml1kskfgv311dyyir-python3.6-cysignals-1.7.2/bin
patching script interpreter paths in /nix/store/p9dsyfc1h2lkrd4ml1kskfgv311dyyir-python3.6-cysignals-1.7.2
checking for references to /build in /nix/store/p9dsyfc1h2lkrd4ml1kskfgv311dyyir-python3.6-cysignals-1.7.2...
wrapping `/nix/store/p9dsyfc1h2lkrd4ml1kskfgv311dyyir-python3.6-cysignals-1.7.2/bin/cysignals-CSI'...
/nix/store/p9dsyfc1h2lkrd4ml1kskfgv311dyyir-python3.6-cysignals-1.7.2
/nix/store/4p6939k8k6zar56290nmw4jfx2qhpyv1-python2.7-cysignals-1.7.2
```
