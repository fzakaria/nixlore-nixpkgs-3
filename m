From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 3.13.0 -> 3.15.0
Date: Fri, 08 Jun 2018 05:45:00 +0000
Message-ID: <41656.c395654197@nixpkgs.nixlore.dev>
In-Reply-To: <41656@nixpkgs.nixlore.dev>
References: <41656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41656#issuecomment-395654197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41656&attempt_id=59c696a3-c3f5-49eb-a853-4d016104d200)

Attempted: wolfssl

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/far4vwhff60hxs5lfw6gbzzy81mhx6h2-wolfssl-3.15.0-doc
checking for references to /build in /nix/store/far4vwhff60hxs5lfw6gbzzy81mhx6h2-wolfssl-3.15.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/g63wnbwdw3z1jnyxrv8bgg0jjmkm4ybz-wolfssl-3.15.0-lib
shrinking /nix/store/g63wnbwdw3z1jnyxrv8bgg0jjmkm4ybz-wolfssl-3.15.0-lib/lib/libwolfssl.so.17.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g63wnbwdw3z1jnyxrv8bgg0jjmkm4ybz-wolfssl-3.15.0-lib/lib
patching script interpreter paths in /nix/store/g63wnbwdw3z1jnyxrv8bgg0jjmkm4ybz-wolfssl-3.15.0-lib
checking for references to /build in /nix/store/g63wnbwdw3z1jnyxrv8bgg0jjmkm4ybz-wolfssl-3.15.0-lib...
/nix/store/gx03mc7m4r07ybly7san7xk3v17pm264-wolfssl-3.15.0
```
