From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 331 -> 332
Date: Tue, 17 Apr 2018 01:21:33 +0000
Message-ID: <39028.c381799263@nixpkgs.nixlore.dev>
In-Reply-To: <39028@nixpkgs.nixlore.dev>
References: <39028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39028#issuecomment-381799263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39028&attempt_id=6b9b71d1-b8c5-4feb-927d-cf58768ebb16)

Attempted: xterm

Partial log (click to expand)
```
shrinking /nix/store/rx2pim4bd3w7jirxlyysg6silq4rwwx5-xterm-332/bin/.xterm-wrapped
shrinking /nix/store/rx2pim4bd3w7jirxlyysg6silq4rwwx5-xterm-332/bin/.resize-wrapped
gzipping man pages under /nix/store/rx2pim4bd3w7jirxlyysg6silq4rwwx5-xterm-332/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rx2pim4bd3w7jirxlyysg6silq4rwwx5-xterm-332/lib  /nix/store/rx2pim4bd3w7jirxlyysg6silq4rwwx5-xterm-332/bin
patching script interpreter paths in /nix/store/rx2pim4bd3w7jirxlyysg6silq4rwwx5-xterm-332
/nix/store/rx2pim4bd3w7jirxlyysg6silq4rwwx5-xterm-332/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rx2pim4bd3w7jirxlyysg6silq4rwwx5-xterm-332/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rx2pim4bd3w7jirxlyysg6silq4rwwx5-xterm-332...
/nix/store/rx2pim4bd3w7jirxlyysg6silq4rwwx5-xterm-332
```
