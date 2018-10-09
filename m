From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.15.3 -> 1.15.5
Date: Tue, 09 Oct 2018 22:35:34 +0000
Message-ID: <48127.c428376620@nixpkgs.nixlore.dev>
In-Reply-To: <48127@nixpkgs.nixlore.dev>
References: <48127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48127#issuecomment-428376620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48127&attempt_id=917674fe-9ce9-4d8f-a446-18d35f693193)

Attempted: nginxMainline

Partial log (click to expand)
```
        || mkdir -p '/nix/store/qlf6jga4gigzhrdw9wlnxivdhdqddxrg-nginx-1.15.5/logs'
test -d '/nix/store/qlf6jga4gigzhrdw9wlnxivdhdqddxrg-nginx-1.15.5/html' \
        || cp -R html '/nix/store/qlf6jga4gigzhrdw9wlnxivdhdqddxrg-nginx-1.15.5'
test -d '/nix/store/qlf6jga4gigzhrdw9wlnxivdhdqddxrg-nginx-1.15.5/logs' \
        || mkdir -p '/nix/store/qlf6jga4gigzhrdw9wlnxivdhdqddxrg-nginx-1.15.5/logs'
make[1]: Leaving directory '/private/tmp/nix-build-nginx-1.15.5.drv-0/nginx-1.15.5'
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qlf6jga4gigzhrdw9wlnxivdhdqddxrg-nginx-1.15.5/bin
patching script interpreter paths in /nix/store/qlf6jga4gigzhrdw9wlnxivdhdqddxrg-nginx-1.15.5
```
