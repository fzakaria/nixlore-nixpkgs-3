From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfortran: fix darwin build on hydra
Date: Sun, 24 Jun 2018 13:27:28 +0000
Message-ID: <42523.c399756517@nixpkgs.nixlore.dev>
In-Reply-To: <42523@nixpkgs.nixlore.dev>
References: <42523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42523#issuecomment-399756517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42523&attempt_id=d7e3895c-2637-44f4-a3b2-70d6ceac128d)

Attempted: gfortran

Partial log (click to expand)
```
these paths will be fetched (26.91 MiB download, 120.68 MiB unpacked):
  /nix/store/7d8lyc9fkz4z09lwnsb8psqg0ryw1b9z-gfortran-7.3.0
  /nix/store/bhwkg92fbgcqv6hqxbcblvaxkkbcqsr5-gfortran-wrapper-7.3.0
  /nix/store/prfa9kmfqffr325gg60hhnpmizb86l7j-gfortran-7.3.0-lib
  /nix/store/xhba18y9yrnwivcf2bgp0d6wa8b9xj5v-isl-0.17.1
copying path '/nix/store/xhba18y9yrnwivcf2bgp0d6wa8b9xj5v-isl-0.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/prfa9kmfqffr325gg60hhnpmizb86l7j-gfortran-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/7d8lyc9fkz4z09lwnsb8psqg0ryw1b9z-gfortran-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bhwkg92fbgcqv6hqxbcblvaxkkbcqsr5-gfortran-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/bhwkg92fbgcqv6hqxbcblvaxkkbcqsr5-gfortran-wrapper-7.3.0
```
