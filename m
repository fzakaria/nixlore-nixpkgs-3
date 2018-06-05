From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 6.99.14.3 -> 7.0.0
Date: Tue, 05 Jun 2018 23:49:29 +0000
Message-ID: <41515.c394895974@nixpkgs.nixlore.dev>
In-Reply-To: <41515@nixpkgs.nixlore.dev>
References: <41515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41515#issuecomment-394895974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41515&attempt_id=8e899c1d-fb98-4256-ab1c-28b0759a95b8)

Attempted: renpy

Partial log (click to expand)
```
shrinking /nix/store/ahy8smyhk0l4jhca9gnzvw7pgl82aw0z-renpy-7.0.0/share/renpy/module/renpy/gl/glrtt_copy.so
shrinking /nix/store/ahy8smyhk0l4jhca9gnzvw7pgl82aw0z-renpy-7.0.0/share/renpy/module/renpy/audio/renpysound.so
shrinking /nix/store/ahy8smyhk0l4jhca9gnzvw7pgl82aw0z-renpy-7.0.0/share/renpy/module/_renpybidi.so
shrinking /nix/store/ahy8smyhk0l4jhca9gnzvw7pgl82aw0z-renpy-7.0.0/share/renpy/module/_renpy.so
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahy8smyhk0l4jhca9gnzvw7pgl82aw0z-renpy-7.0.0/bin
patching script interpreter paths in /nix/store/ahy8smyhk0l4jhca9gnzvw7pgl82aw0z-renpy-7.0.0
/nix/store/ahy8smyhk0l4jhca9gnzvw7pgl82aw0z-renpy-7.0.0/share/renpy/renpy.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python2"
/nix/store/ahy8smyhk0l4jhca9gnzvw7pgl82aw0z-renpy-7.0.0/share/renpy/sphinx/build.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ahy8smyhk0l4jhca9gnzvw7pgl82aw0z-renpy-7.0.0...
```
