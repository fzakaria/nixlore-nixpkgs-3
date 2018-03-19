From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Mon, 19 Mar 2018 01:14:58 +0000
Message-ID: <37196.c374074890@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374074890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=68f287b0-3e36-403a-80ed-f57cb556975c)

Attempted: arrow-cpp, gflags, rapidjson

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0
shrinking /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0/lib/libarrow_python.so.0.0.0
shrinking /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0/lib/libarrow.so.0.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0/lib
patching script interpreter paths in /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0
checking for references to /tmp/nix-build-arrow-cpp-0.8.0.drv-0 in /nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0...
/nix/store/b9lfbqj2852ygbdkjc0fwwdb144g8maq-arrow-cpp-0.8.0
/nix/store/fgb8lksg8if621xfgiq5vxhgdhb8j44c-gflags-2.2.1
/nix/store/vqcay13srn61609ja4bzzn27c0mnf6r6-rapidjson-1.1.0
```
