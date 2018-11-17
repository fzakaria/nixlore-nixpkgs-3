From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: 20170425 -> unstable-2018-03-25
Date: Sat, 17 Nov 2018 19:58:24 +0000
Message-ID: <50517.c439643479@nixpkgs.nixlore.dev>
In-Reply-To: <50517@nixpkgs.nixlore.dev>
References: <50517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50517#issuecomment-439643479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50517&attempt_id=ce35f121-059d-469f-ac1f-fa1f40de5d84)

Attempted: planner

Partial log (click to expand)
```
shrinking /nix/store/fkfiml9w1r86wcb9mdzhrkyfzblb09wi-planner-unstable-20180325/lib/planner/plugins/libxmlplanner-plugin.so
shrinking /nix/store/fkfiml9w1r86wcb9mdzhrkyfzblb09wi-planner-unstable-20180325/lib/planner/plugins/libhtml-plugin.so
shrinking /nix/store/fkfiml9w1r86wcb9mdzhrkyfzblb09wi-planner-unstable-20180325/lib/planner/plugins/libmsp-plugin.so
shrinking /nix/store/fkfiml9w1r86wcb9mdzhrkyfzblb09wi-planner-unstable-20180325/lib/planner/storage-modules/libstorage-mrproject-1.so
shrinking /nix/store/fkfiml9w1r86wcb9mdzhrkyfzblb09wi-planner-unstable-20180325/bin/planner
gzipping man pages under /nix/store/fkfiml9w1r86wcb9mdzhrkyfzblb09wi-planner-unstable-20180325/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkfiml9w1r86wcb9mdzhrkyfzblb09wi-planner-unstable-20180325/lib  /nix/store/fkfiml9w1r86wcb9mdzhrkyfzblb09wi-planner-unstable-20180325/bin
patching script interpreter paths in /nix/store/fkfiml9w1r86wcb9mdzhrkyfzblb09wi-planner-unstable-20180325
checking for references to /build in /nix/store/fkfiml9w1r86wcb9mdzhrkyfzblb09wi-planner-unstable-20180325...
```
