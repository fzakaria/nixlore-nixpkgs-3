From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pvlib: init at 0.5.2
Date: Thu, 07 Jun 2018 09:09:35 +0000
Message-ID: <41562.c395349791@nixpkgs.nixlore.dev>
In-Reply-To: <41562@nixpkgs.nixlore.dev>
References: <41562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41562#issuecomment-395349791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41562&attempt_id=bd944ca6-6919-414e-a5d2-192f3316283d)

Attempted: python2.pkgs.pvlib, python3.pkgs.pvlib

Partial log (click to expand)
```
Successfully installed pvlib-0.5.2
/build/pvlib-0.5.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jasp7nx0rq2d5z2s0lz0msjcqpmyjg18-python3.6-pvlib-0.5.2
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jasp7nx0rq2d5z2s0lz0msjcqpmyjg18-python3.6-pvlib-0.5.2/lib
patching script interpreter paths in /nix/store/jasp7nx0rq2d5z2s0lz0msjcqpmyjg18-python3.6-pvlib-0.5.2
checking for references to /build in /nix/store/jasp7nx0rq2d5z2s0lz0msjcqpmyjg18-python3.6-pvlib-0.5.2...
/nix/store/ng3pnp4mgc706jvis6i0j3qppm95vsdg-python2.7-pvlib-0.5.2
/nix/store/jasp7nx0rq2d5z2s0lz0msjcqpmyjg18-python3.6-pvlib-0.5.2
```
