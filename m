From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxml: init at 6.1.4
Date: Tue, 24 Jul 2018 14:48:31 +0000
Message-ID: <44048.c407434153@nixpkgs.nixlore.dev>
In-Reply-To: <44048@nixpkgs.nixlore.dev>
References: <44048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44048#issuecomment-407434153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44048&attempt_id=ee22fc93-c2ff-476c-855e-7f90c8460734)

Attempted: dbxml

Partial log (click to expand)
```
shrinking /nix/store/5nvqx848aa10lb0mr751pwp4idlmjppx-dbxml-6.1.4/bin/dbxml_load_container
shrinking /nix/store/5nvqx848aa10lb0mr751pwp4idlmjppx-dbxml-6.1.4/bin/dbxml_load
shrinking /nix/store/5nvqx848aa10lb0mr751pwp4idlmjppx-dbxml-6.1.4/bin/dbxml_dump
shrinking /nix/store/5nvqx848aa10lb0mr751pwp4idlmjppx-dbxml-6.1.4/bin/dbxml
shrinking /nix/store/5nvqx848aa10lb0mr751pwp4idlmjppx-dbxml-6.1.4/lib/libdbxml-6.1.so
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5nvqx848aa10lb0mr751pwp4idlmjppx-dbxml-6.1.4/lib  /nix/store/5nvqx848aa10lb0mr751pwp4idlmjppx-dbxml-6.1.4/bin
patching script interpreter paths in /nix/store/5nvqx848aa10lb0mr751pwp4idlmjppx-dbxml-6.1.4
checking for references to /build in /nix/store/5nvqx848aa10lb0mr751pwp4idlmjppx-dbxml-6.1.4...
/nix/store/5nvqx848aa10lb0mr751pwp4idlmjppx-dbxml-6.1.4
```
