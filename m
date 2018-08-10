From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: avoid a warning on Darwin
Date: Fri, 10 Aug 2018 17:29:56 +0000
Message-ID: <44875.c412151491@nixpkgs.nixlore.dev>
In-Reply-To: <44875@nixpkgs.nixlore.dev>
References: <44875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44875#issuecomment-412151491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44875&attempt_id=81c196f7-62dc-4634-b9bd-2620b34c0584)

Attempted: gdbm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/d482h34a2w2adnv8a3wq70xpd26qcq6v-gnugrep-3.1
shrinking /nix/store/d482h34a2w2adnv8a3wq70xpd26qcq6v-gnugrep-3.1/bin/grep
gzipping man pages under /nix/store/d482h34a2w2adnv8a3wq70xpd26qcq6v-gnugrep-3.1/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/d482h34a2w2adnv8a3wq70xpd26qcq6v-gnugrep-3.1/bin
checking for references to /build in /nix/store/d482h34a2w2adnv8a3wq70xpd26qcq6v-gnugrep-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/8wsnm421kqc07yhmzh9hq9s52r3405zi-gnugrep-3.1-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/8wsnm421kqc07yhmzh9hq9s52r3405zi-gnugrep-3.1-info...
/nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17
```
