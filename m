From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Sat, 13 Oct 2018 22:10:01 +0000
Message-ID: <48337.c429579371@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-429579371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48337&attempt_id=37ec6eb6-9757-406e-abb6-4f7c1fd37744)

Attempted: nginx

Partial log (click to expand)
```
        || mkdir -p '/nix/store/nc4hcpmi05q8wb0f4hp56q5cn72lip4d-nginx-1.14.0/logs'
test -d '/nix/store/nc4hcpmi05q8wb0f4hp56q5cn72lip4d-nginx-1.14.0/html' \
        || cp -R html '/nix/store/nc4hcpmi05q8wb0f4hp56q5cn72lip4d-nginx-1.14.0'
test -d '/nix/store/nc4hcpmi05q8wb0f4hp56q5cn72lip4d-nginx-1.14.0/logs' \
        || mkdir -p '/nix/store/nc4hcpmi05q8wb0f4hp56q5cn72lip4d-nginx-1.14.0/logs'
make[1]: Leaving directory '/private/tmp/nix-build-nginx-1.14.0.drv-0/nginx-1.14.0'
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nc4hcpmi05q8wb0f4hp56q5cn72lip4d-nginx-1.14.0/bin
patching script interpreter paths in /nix/store/nc4hcpmi05q8wb0f4hp56q5cn72lip4d-nginx-1.14.0
```
