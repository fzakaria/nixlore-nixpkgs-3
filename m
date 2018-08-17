From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbuilder: 1.0.0 -> 1.0.1
Date: Fri, 17 Aug 2018 08:28:37 +0000
Message-ID: <45216.c413795692@nixpkgs.nixlore.dev>
In-Reply-To: <45216@nixpkgs.nixlore.dev>
References: <45216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45216#issuecomment-413795692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45216&attempt_id=598b3377-72b5-4057-88ac-1bb0e73a8689)

Attempted: jbuilder

Partial log (click to expand)
```
shrinking /nix/store/hnvwcdmfg700lv7qmlqc65lky4fwflq8-jbuilder-1.0.1/lib/ocaml/4.06.1/site-lib/dune/usexp/usexp.cmxs
shrinking /nix/store/hnvwcdmfg700lv7qmlqc65lky4fwflq8-jbuilder-1.0.1/lib/ocaml/4.06.1/site-lib/dune/which-program/which_program.cmxs
shrinking /nix/store/hnvwcdmfg700lv7qmlqc65lky4fwflq8-jbuilder-1.0.1/lib/ocaml/4.06.1/site-lib/dune/which-program/dune/which_program_dune.cmxs
shrinking /nix/store/hnvwcdmfg700lv7qmlqc65lky4fwflq8-jbuilder-1.0.1/lib/ocaml/4.06.1/site-lib/dune/which-program/jbuilder/which_program_jbuilder.cmxs
gzipping man pages under /nix/store/hnvwcdmfg700lv7qmlqc65lky4fwflq8-jbuilder-1.0.1/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hnvwcdmfg700lv7qmlqc65lky4fwflq8-jbuilder-1.0.1/lib  /nix/store/hnvwcdmfg700lv7qmlqc65lky4fwflq8-jbuilder-1.0.1/bin
patching script interpreter paths in /nix/store/hnvwcdmfg700lv7qmlqc65lky4fwflq8-jbuilder-1.0.1
checking for references to /build in /nix/store/hnvwcdmfg700lv7qmlqc65lky4fwflq8-jbuilder-1.0.1...
/nix/store/hnvwcdmfg700lv7qmlqc65lky4fwflq8-jbuilder-1.0.1
```
