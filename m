From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] trivial: tiny cleanups and fixes
Date: Thu, 08 Nov 2018 06:32:50 +0000
Message-ID: <49864.c436888205@nixpkgs.nixlore.dev>
In-Reply-To: <49864@nixpkgs.nixlore.dev>
References: <49864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49864#issuecomment-436888205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49864&attempt_id=9a8355b3-067b-46d0-9572-7ab831690351)

Attempted: espeak-ng, gnuradio-rds, mesa

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zrkzcpj5qdx2zrh15kh77c6pk9dmwrn5-gnuradio-rds-1.0.0
shrinking /nix/store/zrkzcpj5qdx2zrh15kh77c6pk9dmwrn5-gnuradio-rds-1.0.0/lib/python2.7/site-packages/rds/_rds_swig.so
shrinking /nix/store/zrkzcpj5qdx2zrh15kh77c6pk9dmwrn5-gnuradio-rds-1.0.0/lib/libgnuradio-rds-3.7.0git.so.0.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zrkzcpj5qdx2zrh15kh77c6pk9dmwrn5-gnuradio-rds-1.0.0/lib
patching script interpreter paths in /nix/store/zrkzcpj5qdx2zrh15kh77c6pk9dmwrn5-gnuradio-rds-1.0.0
checking for references to /build in /nix/store/zrkzcpj5qdx2zrh15kh77c6pk9dmwrn5-gnuradio-rds-1.0.0...
/nix/store/3sq9iscbz3v3c7az4kn9phs713yc9cw4-espeak-ng-1.49.2
/nix/store/zrkzcpj5qdx2zrh15kh77c6pk9dmwrn5-gnuradio-rds-1.0.0
/nix/store/ywxaw0sb94xxswqap1aygipw69y3m9my-mesa-noglu-18.2.2
```
