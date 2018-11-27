From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.15.6 -> 1.15.7
Date: Tue, 27 Nov 2018 20:16:22 +0000
Message-ID: <51139.c442201758@nixpkgs.nixlore.dev>
In-Reply-To: <51139@nixpkgs.nixlore.dev>
References: <51139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51139#issuecomment-442201758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51139&attempt_id=d11487ea-c5d1-4cf9-8c15-75aaaa0e027a)

Attempted: nginxMainline

Partial log (click to expand)
```
test -d '/nix/store/vkh6knpp776nnxpwphgxjr1nlfx0gkpy-nginx-1.15.7/logs' \
        || mkdir -p '/nix/store/vkh6knpp776nnxpwphgxjr1nlfx0gkpy-nginx-1.15.7/logs'
make[1]: Leaving directory '/build/nginx-1.15.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vkh6knpp776nnxpwphgxjr1nlfx0gkpy-nginx-1.15.7
shrinking /nix/store/vkh6knpp776nnxpwphgxjr1nlfx0gkpy-nginx-1.15.7/bin/nginx
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vkh6knpp776nnxpwphgxjr1nlfx0gkpy-nginx-1.15.7/bin
patching script interpreter paths in /nix/store/vkh6knpp776nnxpwphgxjr1nlfx0gkpy-nginx-1.15.7
checking for references to /build in /nix/store/vkh6knpp776nnxpwphgxjr1nlfx0gkpy-nginx-1.15.7...
```
