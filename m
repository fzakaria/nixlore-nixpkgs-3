From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sassc: 3.4.5 -> 3.4.8
Date: Wed, 28 Feb 2018 04:01:37 +0000
Message-ID: <36010.c369114321@nixpkgs.nixlore.dev>
In-Reply-To: <36010@nixpkgs.nixlore.dev>
References: <36010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36010#issuecomment-369114321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36010&attempt_id=d3fab1ef-7a63-43a2-bc3b-4b81dbb6920f)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/ji4msrd4r8hj91yzacv5wrrajksmbrvw-sassc-3.4.8/bin'
  /nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash ./libtool   --mode=install /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c sassc '/nix/store/ji4msrd4r8hj91yzacv5wrrajksmbrvw-sassc-3.4.8/bin'
libtool: install: /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c sassc /nix/store/ji4msrd4r8hj91yzacv5wrrajksmbrvw-sassc-3.4.8/bin/sassc
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/private/tmp/nix-build-sassc-3.4.8.drv-0/sassc-3.4.8'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ji4msrd4r8hj91yzacv5wrrajksmbrvw-sassc-3.4.8/bin
patching script interpreter paths in /nix/store/ji4msrd4r8hj91yzacv5wrrajksmbrvw-sassc-3.4.8
/nix/store/ji4msrd4r8hj91yzacv5wrrajksmbrvw-sassc-3.4.8
```
