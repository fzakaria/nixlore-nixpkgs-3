From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: 0.13.68 -> 0.13.69
Date: Fri, 30 Mar 2018 15:14:54 +0000
Message-ID: <38123.c377546880@nixpkgs.nixlore.dev>
In-Reply-To: <38123@nixpkgs.nixlore.dev>
References: <38123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38123#issuecomment-377546880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38123&attempt_id=116374f3-0b30-41c0-89f1-a57e25264aa9)

Attempted: zziplib

Partial log (click to expand)
```
shrinking /nix/store/9lh4yxh3lq6mv354jvbd3gqjv4dha740-zziplib-0.13.69/bin/unzip-mem
shrinking /nix/store/9lh4yxh3lq6mv354jvbd3gqjv4dha740-zziplib-0.13.69/lib/libzzipmmapped-0.so.13.0.69
shrinking /nix/store/9lh4yxh3lq6mv354jvbd3gqjv4dha740-zziplib-0.13.69/lib/libzzipfseeko-0.so.13.0.69
shrinking /nix/store/9lh4yxh3lq6mv354jvbd3gqjv4dha740-zziplib-0.13.69/lib/libzzipwrap-0.so.13.0.69
shrinking /nix/store/9lh4yxh3lq6mv354jvbd3gqjv4dha740-zziplib-0.13.69/lib/libzzip-0.so.13.0.69
gzipping man pages under /nix/store/9lh4yxh3lq6mv354jvbd3gqjv4dha740-zziplib-0.13.69/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9lh4yxh3lq6mv354jvbd3gqjv4dha740-zziplib-0.13.69/lib  /nix/store/9lh4yxh3lq6mv354jvbd3gqjv4dha740-zziplib-0.13.69/bin 
patching script interpreter paths in /nix/store/9lh4yxh3lq6mv354jvbd3gqjv4dha740-zziplib-0.13.69
checking for references to /tmp/nix-build-zziplib-0.13.69.drv-0 in /nix/store/9lh4yxh3lq6mv354jvbd3gqjv4dha740-zziplib-0.13.69...
```
