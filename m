From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reason: 3.3.3 -> 3.3.7
Date: Sun, 28 Oct 2018 10:01:54 +0000
Message-ID: <49325.c433691349@nixpkgs.nixlore.dev>
In-Reply-To: <49325@nixpkgs.nixlore.dev>
References: <49325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49325#issuecomment-433691349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49325&attempt_id=09ae491e-1287-4c08-b1d6-d25631def80b)

Attempted: reason

Partial log (click to expand)
```
shrinking /nix/store/ax0yc8g8zc54bd3qrh66l6b6liqs88q7-ocaml4.06.1-reason-3.3.7/bin/refmt
shrinking /nix/store/ax0yc8g8zc54bd3qrh66l6b6liqs88q7-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/reason/reason.cmxs
shrinking /nix/store/ax0yc8g8zc54bd3qrh66l6b6liqs88q7-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/reason/easy_format/reason.easy_format.cmxs
shrinking /nix/store/ax0yc8g8zc54bd3qrh66l6b6liqs88q7-ocaml4.06.1-reason-3.3.7/lib/ocaml/4.06.1/site-lib/rtop/rtop.cmxs
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ax0yc8g8zc54bd3qrh66l6b6liqs88q7-ocaml4.06.1-reason-3.3.7/lib  /nix/store/ax0yc8g8zc54bd3qrh66l6b6liqs88q7-ocaml4.06.1-reason-3.3.7/bin
patching script interpreter paths in /nix/store/ax0yc8g8zc54bd3qrh66l6b6liqs88q7-ocaml4.06.1-reason-3.3.7
/nix/store/ax0yc8g8zc54bd3qrh66l6b6liqs88q7-ocaml4.06.1-reason-3.3.7/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/hwf2kgm1ad03dibzxc7ym5dvfjysvp7h-ocaml-4.06.1/bin/ocaml"
checking for references to /build in /nix/store/ax0yc8g8zc54bd3qrh66l6b6liqs88q7-ocaml4.06.1-reason-3.3.7...
/nix/store/ax0yc8g8zc54bd3qrh66l6b6liqs88q7-ocaml4.06.1-reason-3.3.7
```
