From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.9 -> 0.23.10
Date: Fri, 09 Mar 2018 14:25:37 +0000
Message-ID: <36653.c371826284@nixpkgs.nixlore.dev>
In-Reply-To: <36653@nixpkgs.nixlore.dev>
References: <36653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36653#issuecomment-371826284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36653&attempt_id=28b114c1-a04a-493b-9738-a5ef923c5f69)

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/lficd3ji0sq6ldnlchwj95afzigmp2gb-p11-kit-0.23.10-dev/lib/pkgconfig/p11-kit-1.pc' includedir to output /nix/store/lficd3ji0sq6ldnlchwj95afzigmp2gb-p11-kit-0.23.10-dev
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hxbpg4bsgmv93bzwdbfg7m2pl3zsc3d2-p11-kit-0.23.10/lib  /nix/store/hxbpg4bsgmv93bzwdbfg7m2pl3zsc3d2-p11-kit-0.23.10/libexec
patching script interpreter paths in /nix/store/hxbpg4bsgmv93bzwdbfg7m2pl3zsc3d2-p11-kit-0.23.10
/nix/store/hxbpg4bsgmv93bzwdbfg7m2pl3zsc3d2-p11-kit-0.23.10/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lficd3ji0sq6ldnlchwj95afzigmp2gb-p11-kit-0.23.10-dev/lib  /nix/store/lficd3ji0sq6ldnlchwj95afzigmp2gb-p11-kit-0.23.10-dev/bin
patching script interpreter paths in /nix/store/lficd3ji0sq6ldnlchwj95afzigmp2gb-p11-kit-0.23.10-dev
/nix/store/hxbpg4bsgmv93bzwdbfg7m2pl3zsc3d2-p11-kit-0.23.10
```
