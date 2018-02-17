From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplehttp2server: init at 3.1.3
Date: Sat, 17 Feb 2018 00:02:17 +0000
Message-ID: <35062.c366393325@nixpkgs.nixlore.dev>
In-Reply-To: <35062@nixpkgs.nixlore.dev>
References: <35062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35062#issuecomment-366393325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35062&attempt_id=657ce92a-3875-4ff7-ad42-62be85b17b41)

Partial log (click to expand)
```
/private/tmp/nix-build-simplehttp2server-3.1.3.drv-0/go /private/tmp/nix-build-simplehttp2server-3.1.3.drv-0
/private/tmp/nix-build-simplehttp2server-3.1.3.drv-0
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/haq6yf17d3a2g8hfzgbplpbfvrycvfbr-simplehttp2server-3.1.3-bin/bin
patching script interpreter paths in /nix/store/haq6yf17d3a2g8hfzgbplpbfvrycvfbr-simplehttp2server-3.1.3-bin
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/3my1j4v5bb8i07611nn9gfnp4z1pxx89-simplehttp2server-3.1.3
/nix/store/3my1j4v5bb8i07611nn9gfnp4z1pxx89-simplehttp2server-3.1.3/share/go/src/github.com/GoogleChromeLabs/simplehttp2server/crosscompile.sh: interpreter directive changed from "/bin/bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/haq6yf17d3a2g8hfzgbplpbfvrycvfbr-simplehttp2server-3.1.3-bin
```
