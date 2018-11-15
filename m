From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: CVE-2018-16843, CVE-2018-16844 updates
Date: Thu, 15 Nov 2018 18:07:58 +0000
Message-ID: <50417.c439136255@nixpkgs.nixlore.dev>
In-Reply-To: <50417@nixpkgs.nixlore.dev>
References: <50417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50417#issuecomment-439136255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50417&attempt_id=92a5ec3f-ae37-463f-9ca7-66e1a4c7de9e)

Attempted: nginxMainline, nginxStable

Partial log (click to expand)
```
test -d '/nix/store/r0qri05npyisb7n9csav2hqmna5brnvv-nginx-1.14.1/logs' \
        || mkdir -p '/nix/store/r0qri05npyisb7n9csav2hqmna5brnvv-nginx-1.14.1/logs'
make[1]: Leaving directory '/build/nginx-1.14.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r0qri05npyisb7n9csav2hqmna5brnvv-nginx-1.14.1
shrinking /nix/store/r0qri05npyisb7n9csav2hqmna5brnvv-nginx-1.14.1/bin/nginx
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r0qri05npyisb7n9csav2hqmna5brnvv-nginx-1.14.1/bin
patching script interpreter paths in /nix/store/r0qri05npyisb7n9csav2hqmna5brnvv-nginx-1.14.1
checking for references to /build in /nix/store/r0qri05npyisb7n9csav2hqmna5brnvv-nginx-1.14.1...
```
