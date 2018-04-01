From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-tools: 2.10.2 -> 2.10.3
Date: Sun, 01 Apr 2018 07:45:54 +0000
Message-ID: <38286.c377769418@nixpkgs.nixlore.dev>
In-Reply-To: <38286@nixpkgs.nixlore.dev>
References: <38286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38286#issuecomment-377769418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38286&attempt_id=92acf0c6-e008-411d-87b5-e6820b7fefba)

Attempted: lttng-tools

Partial log (click to expand)
```
shrinking /nix/store/sm6s7wfi0j9h2jgmkagslay3jwzw3qya-lttng-tools-2.10.3/bin/lttng-relayd
shrinking /nix/store/sm6s7wfi0j9h2jgmkagslay3jwzw3qya-lttng-tools-2.10.3/bin/lttng-crash
shrinking /nix/store/sm6s7wfi0j9h2jgmkagslay3jwzw3qya-lttng-tools-2.10.3/bin/lttng
shrinking /nix/store/sm6s7wfi0j9h2jgmkagslay3jwzw3qya-lttng-tools-2.10.3/lib/lttng/libexec/lttng-consumerd
shrinking /nix/store/sm6s7wfi0j9h2jgmkagslay3jwzw3qya-lttng-tools-2.10.3/lib/liblttng-ctl.so.0.0.0
gzipping man pages under /nix/store/sm6s7wfi0j9h2jgmkagslay3jwzw3qya-lttng-tools-2.10.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sm6s7wfi0j9h2jgmkagslay3jwzw3qya-lttng-tools-2.10.3/lib  /nix/store/sm6s7wfi0j9h2jgmkagslay3jwzw3qya-lttng-tools-2.10.3/bin
patching script interpreter paths in /nix/store/sm6s7wfi0j9h2jgmkagslay3jwzw3qya-lttng-tools-2.10.3
checking for references to /build in /nix/store/sm6s7wfi0j9h2jgmkagslay3jwzw3qya-lttng-tools-2.10.3...
```
