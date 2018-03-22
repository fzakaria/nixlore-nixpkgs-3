From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various cleanups of meson projects
Date: Thu, 22 Mar 2018 09:25:33 +0000
Message-ID: <37613.c375231284@nixpkgs.nixlore.dev>
In-Reply-To: <37613@nixpkgs.nixlore.dev>
References: <37613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37613#issuecomment-375231284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37613&attempt_id=50d91c58-2ca8-46a0-b26c-5ba9cdfe489e)

Attempted: gnome3.libgee

The following builds were skipped because they don't evaluate on x86_64-darwin: colord, dbus-broker, deja-dup, pipewire, spice-gtk

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
Patching '/nix/store/hcqz48brgfa91in7hk8a2cj9jhaxfn8a-libgee-0.20.1-dev/lib/pkgconfig/gee-0.8.pc' includedir to output /nix/store/hcqz48brgfa91in7hk8a2cj9jhaxfn8a-libgee-0.20.1-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/89m1iyrjlzqcx1dm69d35nvmdlxrin7j-libgee-0.20.1/lib
patching script interpreter paths in /nix/store/89m1iyrjlzqcx1dm69d35nvmdlxrin7j-libgee-0.20.1
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hcqz48brgfa91in7hk8a2cj9jhaxfn8a-libgee-0.20.1-dev/lib
patching script interpreter paths in /nix/store/hcqz48brgfa91in7hk8a2cj9jhaxfn8a-libgee-0.20.1-dev
```
