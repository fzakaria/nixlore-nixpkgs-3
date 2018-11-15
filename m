From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake3: remove
Date: Thu, 15 Nov 2018 17:55:43 +0000
Message-ID: <37658.c439132390@nixpkgs.nixlore.dev>
In-Reply-To: <37658@nixpkgs.nixlore.dev>
References: <37658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658#issuecomment-439132390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37658&attempt_id=2757e01f-32f6-49c0-8350-b1e5af394e53)

Attempted: coq2html, lensfun, ngrep

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qpg125j40pqjzlbr35mcdcnlpakflz97-ngrep-1.47
shrinking /nix/store/qpg125j40pqjzlbr35mcdcnlpakflz97-ngrep-1.47/bin/ngrep
gzipping man pages under /nix/store/qpg125j40pqjzlbr35mcdcnlpakflz97-ngrep-1.47/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qpg125j40pqjzlbr35mcdcnlpakflz97-ngrep-1.47/bin
patching script interpreter paths in /nix/store/qpg125j40pqjzlbr35mcdcnlpakflz97-ngrep-1.47
checking for references to /build in /nix/store/qpg125j40pqjzlbr35mcdcnlpakflz97-ngrep-1.47...
/nix/store/w5cjcb9r725id2qfa74k3npczrlj2icb-coq2html-20170720
/nix/store/f9manfq0k6vw9x445ssvwcl8jx2y4f3w-lensfun-0.3.95
/nix/store/qpg125j40pqjzlbr35mcdcnlpakflz97-ngrep-1.47
```
