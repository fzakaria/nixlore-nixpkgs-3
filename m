From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.15.3 -> 1.15.5
Date: Tue, 09 Oct 2018 22:16:48 +0000
Message-ID: <48127.c428372264@nixpkgs.nixlore.dev>
In-Reply-To: <48127@nixpkgs.nixlore.dev>
References: <48127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48127#issuecomment-428372264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48127&attempt_id=acd55f36-8a43-4706-a8dd-13d124df7848)

Attempted: nginxMainline

Partial log (click to expand)
```
test -d '/nix/store/8vr7cvjzg60aplbnp77924qj3fscv52g-nginx-1.15.5/logs' \
        || mkdir -p '/nix/store/8vr7cvjzg60aplbnp77924qj3fscv52g-nginx-1.15.5/logs'
make[1]: Leaving directory '/build/nginx-1.15.5'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8vr7cvjzg60aplbnp77924qj3fscv52g-nginx-1.15.5
shrinking /nix/store/8vr7cvjzg60aplbnp77924qj3fscv52g-nginx-1.15.5/bin/nginx
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8vr7cvjzg60aplbnp77924qj3fscv52g-nginx-1.15.5/bin
patching script interpreter paths in /nix/store/8vr7cvjzg60aplbnp77924qj3fscv52g-nginx-1.15.5
checking for references to /build in /nix/store/8vr7cvjzg60aplbnp77924qj3fscv52g-nginx-1.15.5...
```
