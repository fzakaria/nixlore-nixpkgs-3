From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speex: 1.2rc2 -> 1.2.0
Date: Mon, 29 Oct 2018 16:05:39 +0000
Message-ID: <49305.c433969857@nixpkgs.nixlore.dev>
In-Reply-To: <49305@nixpkgs.nixlore.dev>
References: <49305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49305#issuecomment-433969857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49305&attempt_id=66679c6c-0b5e-4f99-80b2-47ac2e61d78f)

Attempted: speex

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/56xj6s8c3015ig01nm4l4374n0rb42vd-speex-1.2.0-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/56xj6s8c3015ig01nm4l4374n0rb42vd-speex-1.2.0-dev/lib
patching script interpreter paths in /nix/store/56xj6s8c3015ig01nm4l4374n0rb42vd-speex-1.2.0-dev
checking for references to /build in /nix/store/56xj6s8c3015ig01nm4l4374n0rb42vd-speex-1.2.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/s14pa3cnx30r2hp73dzgbinyfpbmazdk-speex-1.2.0-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s14pa3cnx30r2hp73dzgbinyfpbmazdk-speex-1.2.0-doc
checking for references to /build in /nix/store/s14pa3cnx30r2hp73dzgbinyfpbmazdk-speex-1.2.0-doc...
/nix/store/vvd6byj4hxhdsmia7zqr6qmxc4ga43b3-speex-1.2.0
```
