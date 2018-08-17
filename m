From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.54 -> 0.1.56
Date: Fri, 17 Aug 2018 14:12:31 +0000
Message-ID: <45265.c413878829@nixpkgs.nixlore.dev>
In-Reply-To: <45265@nixpkgs.nixlore.dev>
References: <45265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45265#issuecomment-413878829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45265&attempt_id=17662456-1e81-4a2a-b93c-3329a5d834a2)

Attempted: babl

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/mkdir -p '/nix/store/g4nypcic9pc0w84y9gmic4bw59br31qi-babl-0.1.56/lib/pkgconfig'
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c -m 644 babl.pc '/nix/store/g4nypcic9pc0w84y9gmic4bw59br31qi-babl-0.1.56/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-babl-0.1.56.drv-0/babl-0.1.56'
make[1]: Leaving directory '/private/tmp/nix-build-babl-0.1.56.drv-0/babl-0.1.56'
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4nypcic9pc0w84y9gmic4bw59br31qi-babl-0.1.56/lib
patching script interpreter paths in /nix/store/g4nypcic9pc0w84y9gmic4bw59br31qi-babl-0.1.56
/nix/store/g4nypcic9pc0w84y9gmic4bw59br31qi-babl-0.1.56
```
