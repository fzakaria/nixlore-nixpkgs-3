From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Sat, 20 Oct 2018 03:47:04 +0000
Message-ID: <48733.c431545640@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-431545640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48733&attempt_id=1ac6c169-0bcb-467c-ac10-810c627555e2)

Attempted: mesa

Partial log (click to expand)
```
/nix/store/x5q2hmgd2yv1z171ksls7lj7av1pyjx0-mesa-noglu-18.2.3/lib/libglapi.0.dylib: fixing dylib
/nix/store/x5q2hmgd2yv1z171ksls7lj7av1pyjx0-mesa-noglu-18.2.3/lib/libGLESv1_CM.1.dylib: fixing dylib
/nix/store/x5q2hmgd2yv1z171ksls7lj7av1pyjx0-mesa-noglu-18.2.3/lib/libGLESv2.2.dylib: fixing dylib
/nix/store/x5q2hmgd2yv1z171ksls7lj7av1pyjx0-mesa-noglu-18.2.3/lib/libGLX_mesa.0.dylib: fixing dylib
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bfb88h918mfdymhvkg7khpd2aczxh75y-mesa-noglu-18.2.3-dev/lib
patching script interpreter paths in /nix/store/bfb88h918mfdymhvkg7khpd2aczxh75y-mesa-noglu-18.2.3-dev
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/3yb0grvhk0ln7zhnk8j4qpq155931n1g-mesa-noglu-18.2.3-drivers
/nix/store/x5q2hmgd2yv1z171ksls7lj7av1pyjx0-mesa-noglu-18.2.3
```
