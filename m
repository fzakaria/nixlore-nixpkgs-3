From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: 1.40.1 -> 1.41.0
Date: Sun, 30 Sep 2018 18:46:28 +0000
Message-ID: <44077.c425742184@nixpkgs.nixlore.dev>
In-Reply-To: <44077@nixpkgs.nixlore.dev>
References: <44077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44077#issuecomment-425742184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44077&attempt_id=2e551e85-4041-44cd-b6a9-6345241d84d3)

Attempted: slic3r-prusa3d

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n6p32swhj3p9ds0rn9n0i8zd7wbsc013-slic3r-prusa-edition-1.41.0
shrinking /nix/store/n6p32swhj3p9ds0rn9n0i8zd7wbsc013-slic3r-prusa-edition-1.41.0/lib/slic3r-prusa3d/auto/Slic3r/XS/XS.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n6p32swhj3p9ds0rn9n0i8zd7wbsc013-slic3r-prusa-edition-1.41.0/lib  /nix/store/n6p32swhj3p9ds0rn9n0i8zd7wbsc013-slic3r-prusa-edition-1.41.0/bin
patching script interpreter paths in /nix/store/n6p32swhj3p9ds0rn9n0i8zd7wbsc013-slic3r-prusa-edition-1.41.0
/nix/store/n6p32swhj3p9ds0rn9n0i8zd7wbsc013-slic3r-prusa-edition-1.41.0/bin/.slic3r-prusa3d-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/n6p32swhj3p9ds0rn9n0i8zd7wbsc013-slic3r-prusa-edition-1.41.0...
/nix/store/n6p32swhj3p9ds0rn9n0i8zd7wbsc013-slic3r-prusa-edition-1.41.0
```
