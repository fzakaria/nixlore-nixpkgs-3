From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: add CoreText support for darwin
Date: Wed, 25 Apr 2018 19:12:37 +0000
Message-ID: <39502.c384401752@nixpkgs.nixlore.dev>
In-Reply-To: <39502@nixpkgs.nixlore.dev>
References: <39502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39502#issuecomment-384401752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39502&attempt_id=b0315c1b-ed15-4a66-b86c-f014d44e1922)

Attempted: harfbuzz

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/18hzsj3rsvz1m3q75yiisafwvx3z3ch1-harfbuzz-1.7.6-dev
shrinking /nix/store/18hzsj3rsvz1m3q75yiisafwvx3z3ch1-harfbuzz-1.7.6-dev/bin/hb-ot-shape-closure
shrinking /nix/store/18hzsj3rsvz1m3q75yiisafwvx3z3ch1-harfbuzz-1.7.6-dev/bin/hb-subset
shrinking /nix/store/18hzsj3rsvz1m3q75yiisafwvx3z3ch1-harfbuzz-1.7.6-dev/bin/hb-shape
shrinking /nix/store/18hzsj3rsvz1m3q75yiisafwvx3z3ch1-harfbuzz-1.7.6-dev/bin/hb-view
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/18hzsj3rsvz1m3q75yiisafwvx3z3ch1-harfbuzz-1.7.6-dev/lib  /nix/store/18hzsj3rsvz1m3q75yiisafwvx3z3ch1-harfbuzz-1.7.6-dev/bin
patching script interpreter paths in /nix/store/18hzsj3rsvz1m3q75yiisafwvx3z3ch1-harfbuzz-1.7.6-dev
checking for references to /build in /nix/store/18hzsj3rsvz1m3q75yiisafwvx3z3ch1-harfbuzz-1.7.6-dev...
/nix/store/161fcy6c8pn4ni1xlqz30qj8k95gvzqk-harfbuzz-1.7.6
```
