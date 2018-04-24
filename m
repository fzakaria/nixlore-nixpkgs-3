From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various GNOME updates
Date: Tue, 24 Apr 2018 11:30:06 +0000
Message-ID: <39402.c383897745@nixpkgs.nixlore.dev>
In-Reply-To: <39402@nixpkgs.nixlore.dev>
References: <39402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39402#issuecomment-383897745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39402&attempt_id=b2263bad-2390-4ea1-a6e1-ccfaf2986c12)

Attempted: gnome3.epiphany, gnome3.sushi, libhttpseverywhere, orca

Partial log (click to expand)
```
shrinking /nix/store/q2ihpk4d8w77f1smggidjkga2351d4d6-epiphany-3.28.1.1/lib/epiphany/libephymain.so
shrinking /nix/store/q2ihpk4d8w77f1smggidjkga2351d4d6-epiphany-3.28.1.1/libexec/epiphany/.ephy-profile-migrator-wrapped
shrinking /nix/store/q2ihpk4d8w77f1smggidjkga2351d4d6-epiphany-3.28.1.1/libexec/.epiphany-search-provider-wrapped
shrinking /nix/store/q2ihpk4d8w77f1smggidjkga2351d4d6-epiphany-3.28.1.1/bin/.epiphany-wrapped
gzipping man pages under /nix/store/q2ihpk4d8w77f1smggidjkga2351d4d6-epiphany-3.28.1.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q2ihpk4d8w77f1smggidjkga2351d4d6-epiphany-3.28.1.1/lib  /nix/store/q2ihpk4d8w77f1smggidjkga2351d4d6-epiphany-3.28.1.1/libexec  /nix/store/q2ihpk4d8w77f1smggidjkga2351d4d6-epiphany-3.28.1.1/bin
patching script interpreter paths in /nix/store/q2ihpk4d8w77f1smggidjkga2351d4d6-epiphany-3.28.1.1
checking for references to /build in /nix/store/q2ihpk4d8w77f1smggidjkga2351d4d6-epiphany-3.28.1.1...
error: build of '/nix/store/kkjl1ac9vk8b49gd7354ih0hc8nzjjr0-orca-3.28.1.drv' failed
```
