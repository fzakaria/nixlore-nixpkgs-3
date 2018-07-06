From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r-prusa3d: 1.40.0 -> 1.40.1
Date: Fri, 06 Jul 2018 10:24:14 +0000
Message-ID: <43102.c402994579@nixpkgs.nixlore.dev>
In-Reply-To: <43102@nixpkgs.nixlore.dev>
References: <43102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43102#issuecomment-402994579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43102&attempt_id=b278c7bb-3565-444d-979f-693045bb9400)

Attempted: slic3r-prusa3d

Partial log (click to expand)
```
/build/source/build/xs/XS.cpp: In function 'void XS_Slic3r__Geometry__BoundingBoxf_new_from_points(PerlInterpreter*, CV*)':
/build/source/build/xs/XS.cpp:45121:8: warning: unused variable 'CLASS' [-Wunused-variable]
  char* CLASS = (char *)SvPV_nolen(ST(0))
        ^~~~~
/build/source/build/xs/XS.cpp: In function 'void XS_Slic3r__Geometry__BoundingBoxf3_new(PerlInterpreter*, CV*)':
/build/source/build/xs/XS.cpp:45164:9: warning: unused variable 'CLASS' [-Wunused-variable]
  char * CLASS = (char *)SvPV_nolen(ST(0))
         ^~~~~
building of '/nix/store/73ilbjy9krfim7y9m3bl01n9kj4w9lkj-slic3r-prusa-edition-1.40.1.drv' timed out after 3600 seconds
error: build of '/nix/store/73ilbjy9krfim7y9m3bl01n9kj4w9lkj-slic3r-prusa-edition-1.40.1.drv' failed
```
