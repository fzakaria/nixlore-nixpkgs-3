From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Wed, 21 Mar 2018 00:42:01 +0000
Message-ID: <37196.c374804634@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374804634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=44b88d28-1211-4452-adfc-7868cc9f08b8)

Attempted: arrow-cpp, gflags, parquet-cpp, rapidjson

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vpgqliblsbi0lgnis2067lwdlrqyc45y-parquet-cpp-1.4.0
shrinking /nix/store/vpgqliblsbi0lgnis2067lwdlrqyc45y-parquet-cpp-1.4.0/lib/libparquet.so.1.4.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vpgqliblsbi0lgnis2067lwdlrqyc45y-parquet-cpp-1.4.0/lib
patching script interpreter paths in /nix/store/vpgqliblsbi0lgnis2067lwdlrqyc45y-parquet-cpp-1.4.0
checking for references to /tmp/nix-build-parquet-cpp-1.4.0.drv-0 in /nix/store/vpgqliblsbi0lgnis2067lwdlrqyc45y-parquet-cpp-1.4.0...
/nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0
/nix/store/fgb8lksg8if621xfgiq5vxhgdhb8j44c-gflags-2.2.1
/nix/store/vpgqliblsbi0lgnis2067lwdlrqyc45y-parquet-cpp-1.4.0
/nix/store/vqcay13srn61609ja4bzzn27c0mnf6r6-rapidjson-1.1.0
```
