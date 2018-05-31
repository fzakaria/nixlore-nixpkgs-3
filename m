From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.13.0
Date: Thu, 31 May 2018 07:43:36 +0000
Message-ID: <41303.c393440498@nixpkgs.nixlore.dev>
In-Reply-To: <41303@nixpkgs.nixlore.dev>
References: <41303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41303#issuecomment-393440498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41303&attempt_id=6bf2ffd1-398d-4586-98ad-0c476623cc0d)

Attempted: bind

Partial log (click to expand)
```
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0asxccidf4rkr0c7pdp1dknhdc8viw96-bind-9.13.0-dnsutils/bin
patching script interpreter paths in /nix/store/0asxccidf4rkr0c7pdp1dknhdc8viw96-bind-9.13.0-dnsutils
checking for references to /build in /nix/store/0asxccidf4rkr0c7pdp1dknhdc8viw96-bind-9.13.0-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/qnhppiz3b0y6w24qf74zvd8mgyfpdnkv-bind-9.13.0-host
shrinking /nix/store/qnhppiz3b0y6w24qf74zvd8mgyfpdnkv-bind-9.13.0-host/bin/host
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qnhppiz3b0y6w24qf74zvd8mgyfpdnkv-bind-9.13.0-host/bin
patching script interpreter paths in /nix/store/qnhppiz3b0y6w24qf74zvd8mgyfpdnkv-bind-9.13.0-host
checking for references to /build in /nix/store/qnhppiz3b0y6w24qf74zvd8mgyfpdnkv-bind-9.13.0-host...
```
