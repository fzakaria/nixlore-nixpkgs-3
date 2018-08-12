From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.6 -> 1.1.7
Date: Sun, 12 Aug 2018 18:39:45 +0000
Message-ID: <44933.c412363094@nixpkgs.nixlore.dev>
In-Reply-To: <44933@nixpkgs.nixlore.dev>
References: <44933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44933#issuecomment-412363094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44933&attempt_id=6fd577bd-704b-4bbb-96af-78b6b1b6a3b2)

Attempted: borgbackup

Partial log (click to expand)
```
shrinking /nix/store/wiasgrid99pkv1ajax4bwnxbx2ss0b57-borgbackup-1.1.7/lib/python3.6/site-packages/borg/hashindex.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/wiasgrid99pkv1ajax4bwnxbx2ss0b57-borgbackup-1.1.7/lib/python3.6/site-packages/borg/item.cpython-36m-aarch64-linux-gnu.so
gzipping man pages under /nix/store/wiasgrid99pkv1ajax4bwnxbx2ss0b57-borgbackup-1.1.7/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wiasgrid99pkv1ajax4bwnxbx2ss0b57-borgbackup-1.1.7/lib  /nix/store/wiasgrid99pkv1ajax4bwnxbx2ss0b57-borgbackup-1.1.7/bin
patching script interpreter paths in /nix/store/wiasgrid99pkv1ajax4bwnxbx2ss0b57-borgbackup-1.1.7
checking for references to /build in /nix/store/wiasgrid99pkv1ajax4bwnxbx2ss0b57-borgbackup-1.1.7...
wrapping `/nix/store/wiasgrid99pkv1ajax4bwnxbx2ss0b57-borgbackup-1.1.7/bin/borgfs'...
wrapping `/nix/store/wiasgrid99pkv1ajax4bwnxbx2ss0b57-borgbackup-1.1.7/bin/borg'...
/nix/store/wiasgrid99pkv1ajax4bwnxbx2ss0b57-borgbackup-1.1.7
```
