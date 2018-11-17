From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquidsoap: make it find ladspa plugins
Date: Sat, 17 Nov 2018 14:22:49 +0000
Message-ID: <49891.c439620749@nixpkgs.nixlore.dev>
In-Reply-To: <49891@nixpkgs.nixlore.dev>
References: <49891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49891#issuecomment-439620749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49891&attempt_id=0932059e-99e9-46ef-8ba2-a058037ce5d3)

Attempted: liquidsoap

Partial log (click to expand)
```
make[1]: Leaving directory '/build/liquidsoap-1.3.4-full/liquidsoap-1.3.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pa5l8527lgmn8fx56a4s2ys49ci0c18d-liquidsoap-full-1.3.4
shrinking /nix/store/pa5l8527lgmn8fx56a4s2ys49ci0c18d-liquidsoap-full-1.3.4/bin/liquidsoap
gzipping man pages under /nix/store/pa5l8527lgmn8fx56a4s2ys49ci0c18d-liquidsoap-full-1.3.4/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pa5l8527lgmn8fx56a4s2ys49ci0c18d-liquidsoap-full-1.3.4/lib  /nix/store/pa5l8527lgmn8fx56a4s2ys49ci0c18d-liquidsoap-full-1.3.4/bin
patching script interpreter paths in /nix/store/pa5l8527lgmn8fx56a4s2ys49ci0c18d-liquidsoap-full-1.3.4
checking for references to /build in /nix/store/pa5l8527lgmn8fx56a4s2ys49ci0c18d-liquidsoap-full-1.3.4...
/nix/store/pa5l8527lgmn8fx56a4s2ys49ci0c18d-liquidsoap-full-1.3.4
```
