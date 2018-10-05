From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.1 -> 18.2.2
Date: Fri, 05 Oct 2018 21:20:51 +0000
Message-ID: <47931.c427502149@nixpkgs.nixlore.dev>
In-Reply-To: <47931@nixpkgs.nixlore.dev>
References: <47931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47931#issuecomment-427502149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47931&attempt_id=a9a1d1c2-e53c-4698-86e5-ef60bfc1e278)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ribsd68jvh7fnprl7a9cq0004w94kvq6-mesa-noglu-18.2.2-drivers/lib
patching script interpreter paths in /nix/store/ribsd68jvh7fnprl7a9cq0004w94kvq6-mesa-noglu-18.2.2-drivers
checking for references to /build in /nix/store/ribsd68jvh7fnprl7a9cq0004w94kvq6-mesa-noglu-18.2.2-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/dm6bkpyjfwv8r5ys4q26cdrvp5rxw2bi-mesa-noglu-18.2.2-osmesa
shrinking /nix/store/dm6bkpyjfwv8r5ys4q26cdrvp5rxw2bi-mesa-noglu-18.2.2-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dm6bkpyjfwv8r5ys4q26cdrvp5rxw2bi-mesa-noglu-18.2.2-osmesa/lib
patching script interpreter paths in /nix/store/dm6bkpyjfwv8r5ys4q26cdrvp5rxw2bi-mesa-noglu-18.2.2-osmesa
checking for references to /build in /nix/store/dm6bkpyjfwv8r5ys4q26cdrvp5rxw2bi-mesa-noglu-18.2.2-osmesa...
/nix/store/3ld7j6abj6i9dp05fh67s3kn4jlghvf6-mesa-noglu-18.2.2
```
