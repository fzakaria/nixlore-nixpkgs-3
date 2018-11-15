From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: CVE-2018-16843, CVE-2018-16844 updates
Date: Thu, 15 Nov 2018 21:34:38 +0000
Message-ID: <50417.c439198282@nixpkgs.nixlore.dev>
In-Reply-To: <50417@nixpkgs.nixlore.dev>
References: <50417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50417#issuecomment-439198282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50417&attempt_id=17df3daa-be0c-42cb-bebb-d1d0a5f8571c)

Attempted: nginxMainline, nginxStable

Partial log (click to expand)
```
        || mkdir -p '/nix/store/jg8z6x69yswyb9wjyfgmmmizxxilrv8i-nginx-1.14.1/logs'
test -d '/nix/store/jg8z6x69yswyb9wjyfgmmmizxxilrv8i-nginx-1.14.1/html' \
        || cp -R html '/nix/store/jg8z6x69yswyb9wjyfgmmmizxxilrv8i-nginx-1.14.1'
test -d '/nix/store/jg8z6x69yswyb9wjyfgmmmizxxilrv8i-nginx-1.14.1/logs' \
        || mkdir -p '/nix/store/jg8z6x69yswyb9wjyfgmmmizxxilrv8i-nginx-1.14.1/logs'
make[1]: Leaving directory '/private/tmp/nix-build-nginx-1.14.1.drv-0/nginx-1.14.1'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jg8z6x69yswyb9wjyfgmmmizxxilrv8i-nginx-1.14.1/bin
patching script interpreter paths in /nix/store/jg8z6x69yswyb9wjyfgmmmizxxilrv8i-nginx-1.14.1
```
