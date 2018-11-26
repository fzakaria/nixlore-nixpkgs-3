From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauge: 1.0.2 -> 1.0.3
Date: Mon, 26 Nov 2018 21:38:11 +0000
Message-ID: <51068.c441808564@nixpkgs.nixlore.dev>
In-Reply-To: <51068@nixpkgs.nixlore.dev>
References: <51068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51068#issuecomment-441808564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51068&attempt_id=e907c36c-2378-4213-a842-e857a28fd77f)

Attempted: gauge

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5imwsf6pn5xvwp7zccxfw0vrjqa2083a-gauge-1.0.3-bin
shrinking /nix/store/5imwsf6pn5xvwp7zccxfw0vrjqa2083a-gauge-1.0.3-bin/bin/gauge
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5imwsf6pn5xvwp7zccxfw0vrjqa2083a-gauge-1.0.3-bin/bin
patching script interpreter paths in /nix/store/5imwsf6pn5xvwp7zccxfw0vrjqa2083a-gauge-1.0.3-bin
checking for references to /build in /nix/store/5imwsf6pn5xvwp7zccxfw0vrjqa2083a-gauge-1.0.3-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/5imwsf6pn5xvwp7zccxfw0vrjqa2083a-gauge-1.0.3-bin
```
