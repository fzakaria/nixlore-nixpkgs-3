From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperfine: 0.4.0 -> 1.0.0
Date: Sun, 25 Mar 2018 08:30:14 +0000
Message-ID: <37756.c375954006@nixpkgs.nixlore.dev>
In-Reply-To: <37756@nixpkgs.nixlore.dev>
References: <37756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37756#issuecomment-375954006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37756&attempt_id=d4751c0d-4efa-4c0d-97ef-ae7fde290258)

Attempted: hyperfine

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lr9l5byad16zg5wl0dvqzf31wp6jqf8l-hyperfine-1.0.0
shrinking /nix/store/lr9l5byad16zg5wl0dvqzf31wp6jqf8l-hyperfine-1.0.0/bin/hyperfine
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lr9l5byad16zg5wl0dvqzf31wp6jqf8l-hyperfine-1.0.0/bin
patching script interpreter paths in /nix/store/lr9l5byad16zg5wl0dvqzf31wp6jqf8l-hyperfine-1.0.0
checking for references to /tmp/nix-build-hyperfine-1.0.0.drv-0 in /nix/store/lr9l5byad16zg5wl0dvqzf31wp6jqf8l-hyperfine-1.0.0...
/nix/store/lr9l5byad16zg5wl0dvqzf31wp6jqf8l-hyperfine-1.0.0
```
