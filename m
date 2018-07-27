From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc8: 8.1 -> 8.2
Date: Fri, 27 Jul 2018 15:16:06 +0000
Message-ID: <44151.c408449756@nixpkgs.nixlore.dev>
In-Reply-To: <44151@nixpkgs.nixlore.dev>
References: <44151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44151#issuecomment-408449756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44151&attempt_id=9c5ba6ab-198d-4665-9021-fb621063b84b)

Attempted: gcc8

Partial log (click to expand)
```
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6b3cq57khn5w08i0rjgw9981dshkhl88-gcc-wrapper-8.2.0
patching script interpreter paths in /nix/store/6b3cq57khn5w08i0rjgw9981dshkhl88-gcc-wrapper-8.2.0
checking for references to /build in /nix/store/6b3cq57khn5w08i0rjgw9981dshkhl88-gcc-wrapper-8.2.0...
/nix/store/6b3cq57khn5w08i0rjgw9981dshkhl88-gcc-wrapper-8.2.0
```
