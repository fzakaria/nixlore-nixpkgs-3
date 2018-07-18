From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: 98 -> 99
Date: Wed, 18 Jul 2018 21:55:02 +0000
Message-ID: <43769.c406086489@nixpkgs.nixlore.dev>
In-Reply-To: <43769@nixpkgs.nixlore.dev>
References: <43769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43769#issuecomment-406086489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43769&attempt_id=faa7ca66-153e-4d06-843e-83eee45e58c5)

Attempted: diffoscope

Partial log (click to expand)
```
make: Leaving directory '/build/diffoscope/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/km7psyq4jl6znbkk8gsgdidfjsaxc4hm-diffoscope-99
gzipping man pages under /nix/store/km7psyq4jl6znbkk8gsgdidfjsaxc4hm-diffoscope-99/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/km7psyq4jl6znbkk8gsgdidfjsaxc4hm-diffoscope-99/lib  /nix/store/km7psyq4jl6znbkk8gsgdidfjsaxc4hm-diffoscope-99/bin
patching script interpreter paths in /nix/store/km7psyq4jl6znbkk8gsgdidfjsaxc4hm-diffoscope-99
checking for references to /build in /nix/store/km7psyq4jl6znbkk8gsgdidfjsaxc4hm-diffoscope-99...
wrapping `/nix/store/km7psyq4jl6znbkk8gsgdidfjsaxc4hm-diffoscope-99/bin/diffoscope'...
/nix/store/km7psyq4jl6znbkk8gsgdidfjsaxc4hm-diffoscope-99
```
