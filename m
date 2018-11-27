From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.15.6 -> 1.15.7
Date: Tue, 27 Nov 2018 20:15:39 +0000
Message-ID: <51139.c442201570@nixpkgs.nixlore.dev>
In-Reply-To: <51139@nixpkgs.nixlore.dev>
References: <51139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51139#issuecomment-442201570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51139&attempt_id=49bb3770-4217-4e84-8089-cff073ceacf7)

Attempted: nginxMainline

Partial log (click to expand)
```
test -d '/nix/store/vgs6vlvw694n4sy0jsk5vf2iyynnqsnr-nginx-1.15.7/logs' \
        || mkdir -p '/nix/store/vgs6vlvw694n4sy0jsk5vf2iyynnqsnr-nginx-1.15.7/logs'
make[1]: Leaving directory '/build/nginx-1.15.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vgs6vlvw694n4sy0jsk5vf2iyynnqsnr-nginx-1.15.7
shrinking /nix/store/vgs6vlvw694n4sy0jsk5vf2iyynnqsnr-nginx-1.15.7/bin/nginx
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vgs6vlvw694n4sy0jsk5vf2iyynnqsnr-nginx-1.15.7/bin
patching script interpreter paths in /nix/store/vgs6vlvw694n4sy0jsk5vf2iyynnqsnr-nginx-1.15.7
checking for references to /build in /nix/store/vgs6vlvw694n4sy0jsk5vf2iyynnqsnr-nginx-1.15.7...
```
