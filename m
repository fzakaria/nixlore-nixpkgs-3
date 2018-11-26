From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rpy2: various fixes
Date: Mon, 26 Nov 2018 22:04:45 +0000
Message-ID: <51084.c441816694@nixpkgs.nixlore.dev>
In-Reply-To: <51084@nixpkgs.nixlore.dev>
References: <51084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51084#issuecomment-441816694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51084&attempt_id=8adac716-f14c-430d-b9df-f365904dbb8b)

Attempted: python2.pkgs.rpy2, python3.pkgs.rpy2

Partial log (click to expand)
```
shrinking /nix/store/fnws01bwfyv5yq0h08jz146zbk3gcswr-python3.7-rpy2-2.9.4/lib/python3.7/site-packages/rpy2/rinterface/_rinterface.cpython-37m-aarch64-linux-gnu.so
shrinking /nix/store/fnws01bwfyv5yq0h08jz146zbk3gcswr-python3.7-rpy2-2.9.4/lib/python3.7/site-packages/rpy2/rinterface/_rpy_device.cpython-37m-aarch64-linux-gnu.so
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnws01bwfyv5yq0h08jz146zbk3gcswr-python3.7-rpy2-2.9.4/lib
patching script interpreter paths in /nix/store/s6sca387lxx1a4hpj1b22p61mniiijhm-python2.7-rpy2-2.8.6
checking for references to /build in /nix/store/s6sca387lxx1a4hpj1b22p61mniiijhm-python2.7-rpy2-2.8.6...
patching script interpreter paths in /nix/store/fnws01bwfyv5yq0h08jz146zbk3gcswr-python3.7-rpy2-2.9.4
checking for references to /build in /nix/store/fnws01bwfyv5yq0h08jz146zbk3gcswr-python3.7-rpy2-2.9.4...
/nix/store/s6sca387lxx1a4hpj1b22p61mniiijhm-python2.7-rpy2-2.8.6
/nix/store/fnws01bwfyv5yq0h08jz146zbk3gcswr-python3.7-rpy2-2.9.4
```
