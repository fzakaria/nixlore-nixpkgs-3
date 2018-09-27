From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport 18.09: ocamlPackages.cohttp: 1.0.2 -> 1.1.1
Date: Thu, 27 Sep 2018 17:12:58 +0000
Message-ID: <47311.c425171521@nixpkgs.nixlore.dev>
In-Reply-To: <47311@nixpkgs.nixlore.dev>
References: <47311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47311#issuecomment-425171521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47311&attempt_id=452295ef-6065-4ed3-839a-75e5b91975c9)

Attempted: ocamlPackages.git-unix

Partial log (click to expand)
```
OK
installing
Processing file tls.install as tls.
post-installation fixup
moving /nix/store/42p4b3g29gkl082c3h6nb9lqlk0crvga-ocaml4.06.1-tls-0.9.0/doc to /nix/store/42p4b3g29gkl082c3h6nb9lqlk0crvga-ocaml4.06.1-tls-0.9.0/share/doc
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/42p4b3g29gkl082c3h6nb9lqlk0crvga-ocaml4.06.1-tls-0.9.0/lib
patching script interpreter paths in /nix/store/42p4b3g29gkl082c3h6nb9lqlk0crvga-ocaml4.06.1-tls-0.9.0
cannot build derivation '/nix/store/ajv6d143w16g1p3bk51nsw4ff9l0474c-ocaml4.06.1-git-unix-1.11.5.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ajv6d143w16g1p3bk51nsw4ff9l0474c-ocaml4.06.1-git-unix-1.11.5.drv' failed
```
