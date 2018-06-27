From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] units: 2.16 -> 2.17
Date: Wed, 27 Jun 2018 19:17:11 +0000
Message-ID: <42666.c400798348@nixpkgs.nixlore.dev>
In-Reply-To: <42666@nixpkgs.nixlore.dev>
References: <42666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42666#issuecomment-400798348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42666&attempt_id=01745212-dca6-4f89-af67-631b77bbedce)

Attempted: units

Partial log (click to expand)
```
/nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c units /nix/store/31sfwbmnw4vpchikbc0fv88hwqa6j7pk-units-2.17/bin/`echo units|sed 's,x,x,'`
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/31sfwbmnw4vpchikbc0fv88hwqa6j7pk-units-2.17
shrinking /nix/store/31sfwbmnw4vpchikbc0fv88hwqa6j7pk-units-2.17/bin/units
gzipping man pages under /nix/store/31sfwbmnw4vpchikbc0fv88hwqa6j7pk-units-2.17/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/31sfwbmnw4vpchikbc0fv88hwqa6j7pk-units-2.17/bin
patching script interpreter paths in /nix/store/31sfwbmnw4vpchikbc0fv88hwqa6j7pk-units-2.17
checking for references to /build in /nix/store/31sfwbmnw4vpchikbc0fv88hwqa6j7pk-units-2.17...
/nix/store/31sfwbmnw4vpchikbc0fv88hwqa6j7pk-units-2.17
```
