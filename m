From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uftrace: init at 0.9
Date: Mon, 24 Sep 2018 21:15:43 +0000
Message-ID: <47117.c424127752@nixpkgs.nixlore.dev>
In-Reply-To: <47117@nixpkgs.nixlore.dev>
References: <47117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47117#issuecomment-424127752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47117&attempt_id=42b4030b-08b4-4389-9d5e-ef3beb45c274)

Attempted: uftrace

Partial log (click to expand)
```
unpacking sources
unpacking source archive /nix/store/qkc62m7k3kgsbnhwd7y6yw0r6hhr8k3l-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
configure flags: --prefix=/nix/store/haw2f9m1nx1c3aqr4prd4lsyi64d5kkb-uftrace-0.9
/nix/store/vfz5jm5qzqs8jh64m7rxjd0r6n9ghjwm-stdenv-linux/setup: ./configure: /usr/bin/env: bad interpreter: No such file or directory
builder for '/nix/store/0y362xm44yhrcsncwv031hwz258630mg-uftrace-0.9.drv' failed with exit code 126
error: build of '/nix/store/0y362xm44yhrcsncwv031hwz258630mg-uftrace-0.9.drv' failed
```
