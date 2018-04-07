From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.7.5 -> 1.7.6
Date: Sat, 07 Apr 2018 16:20:58 +0000
Message-ID: <38555.c379481281@nixpkgs.nixlore.dev>
In-Reply-To: <38555@nixpkgs.nixlore.dev>
References: <38555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38555#issuecomment-379481281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38555&attempt_id=0f178f25-8f2c-4f91-b17f-b6afc0aff659)

Attempted: harfbuzz

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/29w8dza7k302jcs0bci6gpqc23n39mm1-harfbuzz-1.7.6-dev
shrinking /nix/store/29w8dza7k302jcs0bci6gpqc23n39mm1-harfbuzz-1.7.6-dev/bin/hb-ot-shape-closure
shrinking /nix/store/29w8dza7k302jcs0bci6gpqc23n39mm1-harfbuzz-1.7.6-dev/bin/hb-subset
shrinking /nix/store/29w8dza7k302jcs0bci6gpqc23n39mm1-harfbuzz-1.7.6-dev/bin/hb-shape
shrinking /nix/store/29w8dza7k302jcs0bci6gpqc23n39mm1-harfbuzz-1.7.6-dev/bin/hb-view
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/29w8dza7k302jcs0bci6gpqc23n39mm1-harfbuzz-1.7.6-dev/lib  /nix/store/29w8dza7k302jcs0bci6gpqc23n39mm1-harfbuzz-1.7.6-dev/bin
patching script interpreter paths in /nix/store/29w8dza7k302jcs0bci6gpqc23n39mm1-harfbuzz-1.7.6-dev
checking for references to /build in /nix/store/29w8dza7k302jcs0bci6gpqc23n39mm1-harfbuzz-1.7.6-dev...
/nix/store/0mdghlwl1sy97h0wv4hkwy1pflpa7b2l-harfbuzz-1.7.6
```
