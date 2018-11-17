From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: 20170425 -> unstable-2018-03-25
Date: Sat, 17 Nov 2018 19:11:44 +0000
Message-ID: <50517.c439640363@nixpkgs.nixlore.dev>
In-Reply-To: <50517@nixpkgs.nixlore.dev>
References: <50517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50517#issuecomment-439640363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50517&attempt_id=61fcbf68-b74f-4c72-ba9e-d83014c090a7)

Attempted: planner

Partial log (click to expand)
```
shrinking /nix/store/fghfvchmgq8zl0qzyrvvip21sfaqfi5x-planner-unstable-20180325/lib/planner/file-modules/libmrp-xml.so
shrinking /nix/store/fghfvchmgq8zl0qzyrvvip21sfaqfi5x-planner-unstable-20180325/lib/planner/file-modules/libmrp-xsl.so
shrinking /nix/store/fghfvchmgq8zl0qzyrvvip21sfaqfi5x-planner-unstable-20180325/lib/planner/storage-modules/libstorage-mrproject-1.so
shrinking /nix/store/fghfvchmgq8zl0qzyrvvip21sfaqfi5x-planner-unstable-20180325/lib/libplanner-1.so.0.0.0
shrinking /nix/store/fghfvchmgq8zl0qzyrvvip21sfaqfi5x-planner-unstable-20180325/bin/planner
gzipping man pages under /nix/store/fghfvchmgq8zl0qzyrvvip21sfaqfi5x-planner-unstable-20180325/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fghfvchmgq8zl0qzyrvvip21sfaqfi5x-planner-unstable-20180325/lib  /nix/store/fghfvchmgq8zl0qzyrvvip21sfaqfi5x-planner-unstable-20180325/bin
patching script interpreter paths in /nix/store/fghfvchmgq8zl0qzyrvvip21sfaqfi5x-planner-unstable-20180325
checking for references to /build in /nix/store/fghfvchmgq8zl0qzyrvvip21sfaqfi5x-planner-unstable-20180325...
```
