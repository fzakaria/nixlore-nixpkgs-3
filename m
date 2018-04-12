From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 2.4.0 -> 2.5.0
Date: Thu, 12 Apr 2018 21:50:20 +0000
Message-ID: <38873.c380955132@nixpkgs.nixlore.dev>
In-Reply-To: <38873@nixpkgs.nixlore.dev>
References: <38873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38873#issuecomment-380955132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38873&attempt_id=e2ab3098-99f4-4402-9ff7-e1cf3af0bc04)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/y17d4fyl6ggvgb2cpgmqp901h06dgwqy-radare2-2.5.0/lib/libr_asm.so.2.5.0
shrinking /nix/store/y17d4fyl6ggvgb2cpgmqp901h06dgwqy-radare2-2.5.0/lib/libr_anal.so.2.5.0
gzipping man pages under /nix/store/y17d4fyl6ggvgb2cpgmqp901h06dgwqy-radare2-2.5.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y17d4fyl6ggvgb2cpgmqp901h06dgwqy-radare2-2.5.0/lib  /nix/store/y17d4fyl6ggvgb2cpgmqp901h06dgwqy-radare2-2.5.0/bin
patching script interpreter paths in /nix/store/y17d4fyl6ggvgb2cpgmqp901h06dgwqy-radare2-2.5.0
/nix/store/y17d4fyl6ggvgb2cpgmqp901h06dgwqy-radare2-2.5.0/bin/ragg2-cc: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/y17d4fyl6ggvgb2cpgmqp901h06dgwqy-radare2-2.5.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/y17d4fyl6ggvgb2cpgmqp901h06dgwqy-radare2-2.5.0...
/nix/store/y17d4fyl6ggvgb2cpgmqp901h06dgwqy-radare2-2.5.0
```
