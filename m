From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openresty: 1.13.6.1 -> 1.13.6.2
Date: Thu, 17 May 2018 09:49:59 +0000
Message-ID: <40648.c389810885@nixpkgs.nixlore.dev>
In-Reply-To: <40648@nixpkgs.nixlore.dev>
References: <40648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40648#issuecomment-389810885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40648&attempt_id=5dbf5767-b5cf-44a5-9b76-e73080f6b1a7)

Attempted: openresty

Partial log (click to expand)
```
test -d '/nix/store/xarxx17xrlmbz5wi1whxjnxkan1xmw05-openresty-1.13.6.2/nginx/logs' \
        || mkdir -p '/nix/store/xarxx17xrlmbz5wi1whxjnxkan1xmw05-openresty-1.13.6.2/nginx/logs'
make[2]: Leaving directory '/private/tmp/nix-build-openresty-1.13.6.2.drv-0/openresty-1.13.6.2/build/nginx-1.13.6'
make[1]: Leaving directory '/private/tmp/nix-build-openresty-1.13.6.2.drv-0/openresty-1.13.6.2/build/nginx-1.13.6'
mkdir -p /nix/store/xarxx17xrlmbz5wi1whxjnxkan1xmw05-openresty-1.13.6.2/site/lualib /nix/store/xarxx17xrlmbz5wi1whxjnxkan1xmw05-openresty-1.13.6.2/site/pod /nix/store/xarxx17xrlmbz5wi1whxjnxkan1xmw05-openresty-1.13.6.2/site/manifest
ln -sf /nix/store/xarxx17xrlmbz5wi1whxjnxkan1xmw05-openresty-1.13.6.2/nginx/sbin/nginx /nix/store/xarxx17xrlmbz5wi1whxjnxkan1xmw05-openresty-1.13.6.2/bin/openresty
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xarxx17xrlmbz5wi1whxjnxkan1xmw05-openresty-1.13.6.2/bin
patching script interpreter paths in /nix/store/xarxx17xrlmbz5wi1whxjnxkan1xmw05-openresty-1.13.6.2
```
