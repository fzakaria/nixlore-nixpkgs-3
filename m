From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joe: 4.4 -> 4.6
Date: Tue, 20 Feb 2018 23:25:58 +0000
Message-ID: <35255.c367157380@nixpkgs.nixlore.dev>
In-Reply-To: <35255@nixpkgs.nixlore.dev>
References: <35255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35255#issuecomment-367157380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35255&attempt_id=e54939a3-d1e9-437e-bd35-7a6739544750)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-joe-4.6.drv-0/joe-4.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sndj56qpk6m6iyc17hl3wdqdadvf0w6w-joe-4.6
shrinking /nix/store/sndj56qpk6m6iyc17hl3wdqdadvf0w6w-joe-4.6/bin/joe
gzipping man pages under /nix/store/sndj56qpk6m6iyc17hl3wdqdadvf0w6w-joe-4.6/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sndj56qpk6m6iyc17hl3wdqdadvf0w6w-joe-4.6/bin 
patching script interpreter paths in /nix/store/sndj56qpk6m6iyc17hl3wdqdadvf0w6w-joe-4.6
checking for references to /tmp/nix-build-joe-4.6.drv-0 in /nix/store/sndj56qpk6m6iyc17hl3wdqdadvf0w6w-joe-4.6...
/nix/store/sndj56qpk6m6iyc17hl3wdqdadvf0w6w-joe-4.6
```
