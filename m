From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplehttp2server: init at 3.1.3
Date: Sat, 17 Feb 2018 00:00:36 +0000
Message-ID: <35062.c366393023@nixpkgs.nixlore.dev>
In-Reply-To: <35062@nixpkgs.nixlore.dev>
References: <35062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35062#issuecomment-366393023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35062&attempt_id=69996eda-a304-420b-bf2d-cdb46fef1084)

Partial log (click to expand)
```
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/is80ihhxf4zz04ir4wyff6d7haid83is-simplehttp2server-3.1.3-bin/bin 
patching script interpreter paths in /nix/store/is80ihhxf4zz04ir4wyff6d7haid83is-simplehttp2server-3.1.3-bin
checking for references to /tmp/nix-build-simplehttp2server-3.1.3.drv-0 in /nix/store/is80ihhxf4zz04ir4wyff6d7haid83is-simplehttp2server-3.1.3-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/dqa5j8gxvsqvzg3rb92z48xyik76filr-simplehttp2server-3.1.3
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dqa5j8gxvsqvzg3rb92z48xyik76filr-simplehttp2server-3.1.3
/nix/store/dqa5j8gxvsqvzg3rb92z48xyik76filr-simplehttp2server-3.1.3/share/go/src/github.com/GoogleChromeLabs/simplehttp2server/crosscompile.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-simplehttp2server-3.1.3.drv-0 in /nix/store/dqa5j8gxvsqvzg3rb92z48xyik76filr-simplehttp2server-3.1.3...
/nix/store/is80ihhxf4zz04ir4wyff6d7haid83is-simplehttp2server-3.1.3-bin
```
