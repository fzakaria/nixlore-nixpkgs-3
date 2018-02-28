From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspecfun: 0.4 -> 0.5.3
Date: Wed, 28 Feb 2018 02:37:59 +0000
Message-ID: <35942.c369101413@nixpkgs.nixlore.dev>
In-Reply-To: <35942@nixpkgs.nixlore.dev>
References: <35942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35942#issuecomment-369101413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35942&attempt_id=086b1aac-b050-4327-90d5-f9c8c670d307)

Partial log (click to expand)
```
mkdir -p /nix/store/8qbl24wcqykb5swdf4ycgkl76bjdykyk-openspecfun-0.5.3/lib
mkdir -p /nix/store/8qbl24wcqykb5swdf4ycgkl76bjdykyk-openspecfun-0.5.3/include
cp -a libopenspecfun.*dylib* /nix/store/8qbl24wcqykb5swdf4ycgkl76bjdykyk-openspecfun-0.5.3/lib/
cp -a libopenspecfun.a /nix/store/8qbl24wcqykb5swdf4ycgkl76bjdykyk-openspecfun-0.5.3/lib/
cp -a Faddeeva/Faddeeva.h /nix/store/8qbl24wcqykb5swdf4ycgkl76bjdykyk-openspecfun-0.5.3/include
post-installation fixup
strip is /nix/store/xh0wwwgqdpb0smq0dgvx7nz26r9p093c-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qbl24wcqykb5swdf4ycgkl76bjdykyk-openspecfun-0.5.3/lib
patching script interpreter paths in /nix/store/8qbl24wcqykb5swdf4ycgkl76bjdykyk-openspecfun-0.5.3
/nix/store/8qbl24wcqykb5swdf4ycgkl76bjdykyk-openspecfun-0.5.3
```
