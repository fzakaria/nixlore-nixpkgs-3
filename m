From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todiff: init at 0.4.0
Date: Sun, 08 Apr 2018 03:09:21 +0000
Message-ID: <38081.c379516064@nixpkgs.nixlore.dev>
In-Reply-To: <38081@nixpkgs.nixlore.dev>
References: <38081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38081#issuecomment-379516064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38081&attempt_id=6096f772-62f2-4f5c-9d76-d415cfb9cc3b)

Attempted: todiff

Partial log (click to expand)
```
-r not specified; omitting directory 'target/release/examples'

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/svgjnlbwzms1xs1mkq7iklsgljf2rczb-todiff-0.4.0
shrinking /nix/store/svgjnlbwzms1xs1mkq7iklsgljf2rczb-todiff-0.4.0/bin/todiff
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/svgjnlbwzms1xs1mkq7iklsgljf2rczb-todiff-0.4.0/bin
patching script interpreter paths in /nix/store/svgjnlbwzms1xs1mkq7iklsgljf2rczb-todiff-0.4.0
checking for references to /tmp/nix-build-todiff-0.4.0.drv-0 in /nix/store/svgjnlbwzms1xs1mkq7iklsgljf2rczb-todiff-0.4.0...
/nix/store/svgjnlbwzms1xs1mkq7iklsgljf2rczb-todiff-0.4.0
```
