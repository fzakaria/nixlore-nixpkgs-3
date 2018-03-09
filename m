From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlibm: 0.5.4 -> 0.5.5
Date: Fri, 09 Mar 2018 13:18:13 +0000
Message-ID: <36640.c371809638@nixpkgs.nixlore.dev>
In-Reply-To: <36640@nixpkgs.nixlore.dev>
References: <36640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36640#issuecomment-371809638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36640&attempt_id=7af51cf5-a112-477c-9e33-6aaebb83ec81)

Partial log (click to expand)
```
mkdir -p /nix/store/9vzd7d0ln9chki3zifkp41n8gd9fnp2i-openlibm-0.5.5/lib/pkgconfig
cp -f -a openlibm.pc /nix/store/9vzd7d0ln9chki3zifkp41n8gd9fnp2i-openlibm-0.5.5/lib/pkgconfig/
mkdir -p /nix/store/9vzd7d0ln9chki3zifkp41n8gd9fnp2i-openlibm-0.5.5/include/openlibm
cp -f -a include/*.h /nix/store/9vzd7d0ln9chki3zifkp41n8gd9fnp2i-openlibm-0.5.5/include/openlibm
cp -f -a src/*.h /nix/store/9vzd7d0ln9chki3zifkp41n8gd9fnp2i-openlibm-0.5.5/include/openlibm
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vzd7d0ln9chki3zifkp41n8gd9fnp2i-openlibm-0.5.5/lib
patching script interpreter paths in /nix/store/9vzd7d0ln9chki3zifkp41n8gd9fnp2i-openlibm-0.5.5
/nix/store/9vzd7d0ln9chki3zifkp41n8gd9fnp2i-openlibm-0.5.5
```
