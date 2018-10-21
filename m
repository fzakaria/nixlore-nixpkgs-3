From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: 1.14.2 -> 1.16.0
Date: Sun, 21 Oct 2018 07:27:25 +0000
Message-ID: <48347.c431645643@nixpkgs.nixlore.dev>
In-Reply-To: <48347@nixpkgs.nixlore.dev>
References: <48347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48347#issuecomment-431645643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48347&attempt_id=d7c6d45f-e97b-4cb1-b760-409b914c4313)

Attempted: libv4l

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h8ydzia6kzabw6rn459jxdm40bz678wc-v4l-utils-1.16.0/lib
patching script interpreter paths in /nix/store/h8ydzia6kzabw6rn459jxdm40bz678wc-v4l-utils-1.16.0
checking for references to /build in /nix/store/h8ydzia6kzabw6rn459jxdm40bz678wc-v4l-utils-1.16.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/49apbff1rfhb033pqzqa0wlryv8ris2w-v4l-utils-1.16.0-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/49apbff1rfhb033pqzqa0wlryv8ris2w-v4l-utils-1.16.0-dev/lib
patching script interpreter paths in /nix/store/49apbff1rfhb033pqzqa0wlryv8ris2w-v4l-utils-1.16.0-dev
checking for references to /build in /nix/store/49apbff1rfhb033pqzqa0wlryv8ris2w-v4l-utils-1.16.0-dev...
/nix/store/h8ydzia6kzabw6rn459jxdm40bz678wc-v4l-utils-1.16.0
```
