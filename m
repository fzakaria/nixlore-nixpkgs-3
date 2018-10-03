From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duo-unix: 1.10.4 -> 1.10.5
Date: Wed, 03 Oct 2018 21:47:00 +0000
Message-ID: <47819.c426814958@nixpkgs.nixlore.dev>
In-Reply-To: <47819@nixpkgs.nixlore.dev>
References: <47819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47819#issuecomment-426814958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47819&attempt_id=0b15520b-1b07-4576-a4bc-b592e0d802a5)

Attempted: duo-unix

Partial log (click to expand)
```
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 README AUTHORS CHANGES LICENSE '/nix/store/405h68jw4hv1mms08hp9mpxf7fq77b3v-duo-unix-1.10.5/share/doc/duo_unix'
make[2]: Leaving directory '/private/tmp/nix-build-duo-unix-1.10.5.drv-0/duo_unix-1.10.5'
make[1]: Leaving directory '/private/tmp/nix-build-duo-unix-1.10.5.drv-0/duo_unix-1.10.5'
post-installation fixup
gzipping man pages under /nix/store/405h68jw4hv1mms08hp9mpxf7fq77b3v-duo-unix-1.10.5/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/405h68jw4hv1mms08hp9mpxf7fq77b3v-duo-unix-1.10.5/lib  /nix/store/405h68jw4hv1mms08hp9mpxf7fq77b3v-duo-unix-1.10.5/sbin
patching script interpreter paths in /nix/store/405h68jw4hv1mms08hp9mpxf7fq77b3v-duo-unix-1.10.5
moving /nix/store/405h68jw4hv1mms08hp9mpxf7fq77b3v-duo-unix-1.10.5/sbin/* to /nix/store/405h68jw4hv1mms08hp9mpxf7fq77b3v-duo-unix-1.10.5/bin
/nix/store/405h68jw4hv1mms08hp9mpxf7fq77b3v-duo-unix-1.10.5
```
