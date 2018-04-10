From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.perf: use prefix instead of DESTDIR
Date: Tue, 10 Apr 2018 13:53:48 +0000
Message-ID: <38682.c380106431@nixpkgs.nixlore.dev>
In-Reply-To: <38682@nixpkgs.nixlore.dev>
References: <38682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38682#issuecomment-380106431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38682&attempt_id=5e2c8d72-527e-44f3-9f9a-4554acaa212e)

Attempted: linuxPackages.perf

Partial log (click to expand)
```
/nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/libexec/perf-core/scripts/python/bin/syscall-counts-report: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/libexec/perf-core/scripts/python/call-graph-from-sql.py: interpreter directive changed from "/usr/bin/python2" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python2"
/nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/libexec/perf-core/scripts/python/sched-migration.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/libexec/perf-core/scripts/python/stat-cpi.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
checking for references to /build in /nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33...
moving /nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/lib64/* to /nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/6gm4mlq4dksna8h66vnlr2zhlg4wgl18-perf-linux-4.14.33-debug
patching script interpreter paths in /nix/store/6gm4mlq4dksna8h66vnlr2zhlg4wgl18-perf-linux-4.14.33-debug
checking for references to /build in /nix/store/6gm4mlq4dksna8h66vnlr2zhlg4wgl18-perf-linux-4.14.33-debug...
/nix/store/7imb9x5akf15162v79kcrf1gv1d1dcg4-perf-linux-4.14.33
```
