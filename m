From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsearch_extras: 0.2 -> 0.3
Date: Mon, 07 May 2018 03:05:54 +0000
Message-ID: <40057.c386945115@nixpkgs.nixlore.dev>
In-Reply-To: <40057@nixpkgs.nixlore.dev>
References: <40057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40057#issuecomment-386945115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40057&attempt_id=0197fbde-61c5-4ffd-b83f-61f4881cad9c)

Attempted: tsearch_extras

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -Wno-unused-command-line-argument -O2  -I. -I./ -I/nix/store/5yb3inwra58x3x846v7yd1ggzqffv430-postgresql-9.6.8/include/server -I/nix/store/5yb3inwra58x3x846v7yd1ggzqffv430-postgresql-9.6.8/include/internal -I/nix/store/6fg11f8q6kcacjbjfh82an6sim3k86pk-libxml2-2.9.7-dev/include/libxml2   -c -o tsearch_extras.o tsearch_extras.c
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -Wno-unused-command-line-argument -O2  -L/nix/store/lrm8kakbs2qf9w2681fh78l47crzssd5-postgresql-9.6.8-lib/lib -L/nix/store/1s98ilgvxr3a86a42fr8fnl27i027z4v-libxml2-2.9.7/lib  -Wl,-dead_strip_dylibs   -bundle -bundle_loader /nix/store/5yb3inwra58x3x846v7yd1ggzqffv430-postgresql-9.6.8/bin/postgres -o tsearch_extras.so tsearch_extras.o
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gwr3lp8283fsvr4r05ks9vgds7xxb9jl-tsearch-extras-0.3/lib  /nix/store/gwr3lp8283fsvr4r05ks9vgds7xxb9jl-tsearch-extras-0.3/bin
patching script interpreter paths in /nix/store/gwr3lp8283fsvr4r05ks9vgds7xxb9jl-tsearch-extras-0.3
/nix/store/gwr3lp8283fsvr4r05ks9vgds7xxb9jl-tsearch-extras-0.3
```
