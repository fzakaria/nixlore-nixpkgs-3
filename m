From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.perf: use prefix instead of DESTDIR
Date: Tue, 10 Apr 2018 13:49:34 +0000
Message-ID: <38682.c380104923@nixpkgs.nixlore.dev>
In-Reply-To: <38682@nixpkgs.nixlore.dev>
References: <38682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38682#issuecomment-380104923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38682&attempt_id=8167aa08-dcf9-45af-b760-5e4cf2c0d46d)

Attempted: linuxPackages.perf

Partial log (click to expand)
```
/nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/libexec/perf-core/scripts/perl/bin/rw-by-file-report: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/libexec/perf-core/scripts/perl/rwtop.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl -w"
/nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/libexec/perf-core/scripts/perl/wakeup-latency.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl -w"
/nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/libexec/perf-core/perf-with-kcore: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-perf-linux-4.14.33.drv-0 in /nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33...
moving /nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/lib64/* to /nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/6gm4mlq4dksna8h66vnlr2zhlg4wgl18-perf-linux-4.14.33-debug
patching script interpreter paths in /nix/store/6gm4mlq4dksna8h66vnlr2zhlg4wgl18-perf-linux-4.14.33-debug
checking for references to /tmp/nix-build-perf-linux-4.14.33.drv-0 in /nix/store/6gm4mlq4dksna8h66vnlr2zhlg4wgl18-perf-linux-4.14.33-debug...
/nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33
```
