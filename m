From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: Recurse into attrs, fix build and remove unneeded overrides
Date: Fri, 13 Jul 2018 21:08:05 +0000
Message-ID: <43444.c404954466@nixpkgs.nixlore.dev>
In-Reply-To: <43444@nixpkgs.nixlore.dev>
References: <43444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43444#issuecomment-404954466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43444&attempt_id=e14cc4d2-4f49-49a9-9fa3-f6d335b007a5)

Attempted: idrisPackages.recursion_schemes

Partial log (click to expand)
```
Installing 00recursion_schemes-idx.ibc to /nix/store/69pz3sy4s2qynr3wmnlmky4gj8kj1y19-idris-recursion_schemes-2018-01-19/libs/recursion_schemes
Attempting to install IdrisDocs for recursion_schemes in: /nix/store/69pz3sy4s2qynr3wmnlmky4gj8kj1y19-idris-recursion_schemes-2018-01-19/doc/recursion_schemes
Warning: Ignoring empty or non-existing namespace 'Data.Functor.Foldable'
post-installation fixup
moving /nix/store/69pz3sy4s2qynr3wmnlmky4gj8kj1y19-idris-recursion_schemes-2018-01-19/doc to /nix/store/69pz3sy4s2qynr3wmnlmky4gj8kj1y19-idris-recursion_schemes-2018-01-19/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/69pz3sy4s2qynr3wmnlmky4gj8kj1y19-idris-recursion_schemes-2018-01-19
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/69pz3sy4s2qynr3wmnlmky4gj8kj1y19-idris-recursion_schemes-2018-01-19
checking for references to /tmp/nix-build-idris-recursion_schemes-2018-01-19.drv-0 in /nix/store/69pz3sy4s2qynr3wmnlmky4gj8kj1y19-idris-recursion_schemes-2018-01-19...
/nix/store/69pz3sy4s2qynr3wmnlmky4gj8kj1y19-idris-recursion_schemes-2018-01-19
```
