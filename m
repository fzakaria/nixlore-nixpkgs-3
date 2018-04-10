From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 3.0.0 -> 4.0.0
Date: Tue, 10 Apr 2018 17:12:08 +0000
Message-ID: <38692.c380177851@nixpkgs.nixlore.dev>
In-Reply-To: <38692@nixpkgs.nixlore.dev>
References: <38692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38692#issuecomment-380177851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38692&attempt_id=3c9aef84-372d-4d62-b634-377ce25bd441)

Attempted: weston

Partial log (click to expand)
```
shrinking /nix/store/0354z3f09fdz91z0gypm630mwyyw9m6d-weston-4.0.0/libexec/weston-screenshooter
shrinking /nix/store/0354z3f09fdz91z0gypm630mwyyw9m6d-weston-4.0.0/libexec/weston-keyboard
shrinking /nix/store/0354z3f09fdz91z0gypm630mwyyw9m6d-weston-4.0.0/libexec/weston-simple-im
shrinking /nix/store/0354z3f09fdz91z0gypm630mwyyw9m6d-weston-4.0.0/libexec/weston-ivi-shell-user-interface
gzipping man pages under /nix/store/0354z3f09fdz91z0gypm630mwyyw9m6d-weston-4.0.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0354z3f09fdz91z0gypm630mwyyw9m6d-weston-4.0.0/lib  /nix/store/0354z3f09fdz91z0gypm630mwyyw9m6d-weston-4.0.0/libexec  /nix/store/0354z3f09fdz91z0gypm630mwyyw9m6d-weston-4.0.0/bin
patching script interpreter paths in /nix/store/0354z3f09fdz91z0gypm630mwyyw9m6d-weston-4.0.0
checking for references to /build in /nix/store/0354z3f09fdz91z0gypm630mwyyw9m6d-weston-4.0.0...
/nix/store/0354z3f09fdz91z0gypm630mwyyw9m6d-weston-4.0.0
```
