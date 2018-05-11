From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobcat: 4.07.00 -> 4.08.03
Date: Fri, 11 May 2018 16:53:49 +0000
Message-ID: <40368.c388421754@nixpkgs.nixlore.dev>
In-Reply-To: <40368@nixpkgs.nixlore.dev>
References: <40368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40368#issuecomment-388421754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40368&attempt_id=9447813d-6c1a-4f83-94dd-0f47b13664fd)

Attempted: bobcat

Partial log (click to expand)
```
  Installation completed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nmcvqnc83nvq64l40lkd38jg6vvm8jr2-bobcat-4.08.03
shrinking /nix/store/nmcvqnc83nvq64l40lkd38jg6vvm8jr2-bobcat-4.08.03/lib/libbobcat.so.4.08.03
gzipping man pages under /nix/store/nmcvqnc83nvq64l40lkd38jg6vvm8jr2-bobcat-4.08.03/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmcvqnc83nvq64l40lkd38jg6vvm8jr2-bobcat-4.08.03/lib
patching script interpreter paths in /nix/store/nmcvqnc83nvq64l40lkd38jg6vvm8jr2-bobcat-4.08.03
checking for references to /build in /nix/store/nmcvqnc83nvq64l40lkd38jg6vvm8jr2-bobcat-4.08.03...
/nix/store/nmcvqnc83nvq64l40lkd38jg6vvm8jr2-bobcat-4.08.03
```
