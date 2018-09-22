From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio-[rds,nacl]: 2016-08-27 -> 1.0.0, 2015-11-05 -> 2017-04-10
Date: Sat, 22 Sep 2018 22:39:39 +0000
Message-ID: <47194.c423778387@nixpkgs.nixlore.dev>
In-Reply-To: <47194@nixpkgs.nixlore.dev>
References: <47194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47194#issuecomment-423778387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47194&attempt_id=bff9ac13-fbd8-4e74-95eb-4cf8da518e5d)

Attempted: gnuradio-nacl, gnuradio-rds

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wr8brbi2i3q6i59jnm80bnyps44m0yxy-gnuradio-rds-1.0.0
shrinking /nix/store/wr8brbi2i3q6i59jnm80bnyps44m0yxy-gnuradio-rds-1.0.0/lib/python2.7/site-packages/rds/_rds_swig.so
shrinking /nix/store/wr8brbi2i3q6i59jnm80bnyps44m0yxy-gnuradio-rds-1.0.0/lib/libgnuradio-rds-3.7.0git.so.0.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wr8brbi2i3q6i59jnm80bnyps44m0yxy-gnuradio-rds-1.0.0/lib
patching script interpreter paths in /nix/store/wr8brbi2i3q6i59jnm80bnyps44m0yxy-gnuradio-rds-1.0.0
checking for references to /build in /nix/store/wr8brbi2i3q6i59jnm80bnyps44m0yxy-gnuradio-rds-1.0.0...
/nix/store/6wqj7myjalf826066j9vcpam1vnjjpfn-gnuradio-nacl-2017-04-10
/nix/store/wr8brbi2i3q6i59jnm80bnyps44m0yxy-gnuradio-rds-1.0.0
```
