From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: 20170425 -> unstable-2018-03-25
Date: Sat, 17 Nov 2018 19:12:13 +0000
Message-ID: <50517.c439640409@nixpkgs.nixlore.dev>
In-Reply-To: <50517@nixpkgs.nixlore.dev>
References: <50517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50517#issuecomment-439640409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50517&attempt_id=eb451b28-e2fa-4bea-a019-118a04b8b966)

Attempted: planner

Partial log (click to expand)
```
shrinking /nix/store/pld8n29bgn8wygmyck6mksdwh6vi22y0-planner-unstable-20180325/lib/planner/plugins/libhtml-plugin.so
shrinking /nix/store/pld8n29bgn8wygmyck6mksdwh6vi22y0-planner-unstable-20180325/lib/planner/storage-modules/libstorage-mrproject-1.so
shrinking /nix/store/pld8n29bgn8wygmyck6mksdwh6vi22y0-planner-unstable-20180325/lib/planner/file-modules/libmrp-xsl.so
shrinking /nix/store/pld8n29bgn8wygmyck6mksdwh6vi22y0-planner-unstable-20180325/lib/planner/file-modules/libmrp-xml.so
shrinking /nix/store/pld8n29bgn8wygmyck6mksdwh6vi22y0-planner-unstable-20180325/lib/libplanner-1.so.0.0.0
gzipping man pages under /nix/store/pld8n29bgn8wygmyck6mksdwh6vi22y0-planner-unstable-20180325/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pld8n29bgn8wygmyck6mksdwh6vi22y0-planner-unstable-20180325/lib  /nix/store/pld8n29bgn8wygmyck6mksdwh6vi22y0-planner-unstable-20180325/bin
patching script interpreter paths in /nix/store/pld8n29bgn8wygmyck6mksdwh6vi22y0-planner-unstable-20180325
checking for references to /build in /nix/store/pld8n29bgn8wygmyck6mksdwh6vi22y0-planner-unstable-20180325...
```
