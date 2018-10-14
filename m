From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Sun, 14 Oct 2018 19:26:34 +0000
Message-ID: <48337.c429654656@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-429654656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48337&attempt_id=9a62ac59-b940-4b15-b76b-f39648a1bace)

Attempted: nginx

Partial log (click to expand)
```
        || mkdir -p '/nix/store/f6zgnxw75r98yr723kix1a3x8v7nmdr9-nginx-1.14.0/logs'
make[1]: Leaving directory '/build/nginx-1.14.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f6zgnxw75r98yr723kix1a3x8v7nmdr9-nginx-1.14.0
shrinking /nix/store/f6zgnxw75r98yr723kix1a3x8v7nmdr9-nginx-1.14.0/bin/nginx
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6zgnxw75r98yr723kix1a3x8v7nmdr9-nginx-1.14.0/bin
patching script interpreter paths in /nix/store/f6zgnxw75r98yr723kix1a3x8v7nmdr9-nginx-1.14.0
checking for references to /build in /nix/store/f6zgnxw75r98yr723kix1a3x8v7nmdr9-nginx-1.14.0...
/nix/store/f6zgnxw75r98yr723kix1a3x8v7nmdr9-nginx-1.14.0
```
