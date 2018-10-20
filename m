From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowman: 0.1.2 -> 0.1.3
Date: Sat, 20 Oct 2018 02:13:54 +0000
Message-ID: <48730.c431540756@nixpkgs.nixlore.dev>
In-Reply-To: <48730@nixpkgs.nixlore.dev>
References: <48730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48730#issuecomment-431540756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48730&attempt_id=98e00eb5-dd4c-4db0-bfa1-ca4657c6003e)

Attempted: snowman

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h7hmr5xi7pjqiyp69rdzsmb21kf9x859-snowman-0.1.3
shrinking /nix/store/h7hmr5xi7pjqiyp69rdzsmb21kf9x859-snowman-0.1.3/bin/snowman
shrinking /nix/store/h7hmr5xi7pjqiyp69rdzsmb21kf9x859-snowman-0.1.3/bin/nocode
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h7hmr5xi7pjqiyp69rdzsmb21kf9x859-snowman-0.1.3/bin
patching script interpreter paths in /nix/store/h7hmr5xi7pjqiyp69rdzsmb21kf9x859-snowman-0.1.3
checking for references to /build in /nix/store/h7hmr5xi7pjqiyp69rdzsmb21kf9x859-snowman-0.1.3...
postPatchMkspecs
/nix/store/h7hmr5xi7pjqiyp69rdzsmb21kf9x859-snowman-0.1.3
```
