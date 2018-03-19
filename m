From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Mon, 19 Mar 2018 20:38:58 +0000
Message-ID: <37196.c374366549@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374366549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=c06b4885-518a-4a4c-87e4-4e416bf6d20e)

Attempted: arrow-cpp, gflags, rapidjson

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0
shrinking /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0/lib/libarrow_python.so.0.0.0
shrinking /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0/lib/libarrow.so.0.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0/lib
patching script interpreter paths in /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0
checking for references to /build in /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0...
/nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0
/nix/store/fgb8lksg8if621xfgiq5vxhgdhb8j44c-gflags-2.2.1
/nix/store/vqcay13srn61609ja4bzzn27c0mnf6r6-rapidjson-1.1.0
```
