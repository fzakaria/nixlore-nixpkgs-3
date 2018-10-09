From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.15.3 -> 1.15.5
Date: Tue, 09 Oct 2018 22:13:59 +0000
Message-ID: <48127.c428371556@nixpkgs.nixlore.dev>
In-Reply-To: <48127@nixpkgs.nixlore.dev>
References: <48127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48127#issuecomment-428371556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48127&attempt_id=f7f97a38-63e8-4abf-8ab7-97f7aab49b46)

Attempted: nginxMainline

Partial log (click to expand)
```
test -d '/nix/store/zlc6vmhvlnzx4qvgvy90yhmmn3nc3cm7-nginx-1.15.5/logs' \
        || mkdir -p '/nix/store/zlc6vmhvlnzx4qvgvy90yhmmn3nc3cm7-nginx-1.15.5/logs'
make[1]: Leaving directory '/build/nginx-1.15.5'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zlc6vmhvlnzx4qvgvy90yhmmn3nc3cm7-nginx-1.15.5
shrinking /nix/store/zlc6vmhvlnzx4qvgvy90yhmmn3nc3cm7-nginx-1.15.5/bin/nginx
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zlc6vmhvlnzx4qvgvy90yhmmn3nc3cm7-nginx-1.15.5/bin
patching script interpreter paths in /nix/store/zlc6vmhvlnzx4qvgvy90yhmmn3nc3cm7-nginx-1.15.5
checking for references to /build in /nix/store/zlc6vmhvlnzx4qvgvy90yhmmn3nc3cm7-nginx-1.15.5...
```
