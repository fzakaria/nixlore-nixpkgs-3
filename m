From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cddlib: 0.94i -> 0.94j
Date: Sun, 05 Aug 2018 18:14:24 +0000
Message-ID: <44508.c410537800@nixpkgs.nixlore.dev>
In-Reply-To: <44508@nixpkgs.nixlore.dev>
References: <44508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44508#issuecomment-410537800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44508&attempt_id=947d0a30-5df9-4abd-90ce-4cf498fe7fe9)

Attempted: sage

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ddghdxh8ak6qrmbs40gipkj3w6x38d79-sage-wrapper-8.3
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ddghdxh8ak6qrmbs40gipkj3w6x38d79-sage-wrapper-8.3/bin
patching script interpreter paths in /nix/store/ddghdxh8ak6qrmbs40gipkj3w6x38d79-sage-wrapper-8.3
checking for references to /build in /nix/store/ddghdxh8ak6qrmbs40gipkj3w6x38d79-sage-wrapper-8.3...
/nix/store/ddghdxh8ak6qrmbs40gipkj3w6x38d79-sage-wrapper-8.3
```
