From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.6.0 -> 3.6.1
Date: Sat, 27 Oct 2018 11:46:06 +0000
Message-ID: <49243.c433613559@nixpkgs.nixlore.dev>
In-Reply-To: <49243@nixpkgs.nixlore.dev>
References: <49243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49243#issuecomment-433613559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49243&attempt_id=bb6a5411-e1b5-4085-bf4f-448c6a3d60ab)

Attempted: matomo

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4fb6l3r5kqsip2skqsy41abima096237-matomo-3.6.1/bin
patching script interpreter paths in /nix/store/4fb6l3r5kqsip2skqsy41abima096237-matomo-3.6.1
/nix/store/4fb6l3r5kqsip2skqsy41abima096237-matomo-3.6.1/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh -e"
/nix/store/4fb6l3r5kqsip2skqsy41abima096237-matomo-3.6.1/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/4fb6l3r5kqsip2skqsy41abima096237-matomo-3.6.1/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/4fb6l3r5kqsip2skqsy41abima096237-matomo-3.6.1/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/4fb6l3r5kqsip2skqsy41abima096237-matomo-3.6.1/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4fb6l3r5kqsip2skqsy41abima096237-matomo-3.6.1...
/nix/store/4fb6l3r5kqsip2skqsy41abima096237-matomo-3.6.1
```
