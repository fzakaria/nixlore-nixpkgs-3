From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-web: init at 0.3.5
Date: Fri, 23 Nov 2018 14:42:17 +0000
Message-ID: <50955.c441257901@nixpkgs.nixlore.dev>
In-Reply-To: <50955@nixpkgs.nixlore.dev>
References: <50955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50955#issuecomment-441257901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50955&attempt_id=f53a1853-044a-40bc-803c-431f16bd4e9e)

Attempted: python27Packages.sqlite-web, python37Packages.sqlite-web

Partial log (click to expand)
```
/build/sqlite-web-0.3.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wwz3rxv8q5sfci6sj2xpd29bng7q1lm3-sqlite-web-0.3.5
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wwz3rxv8q5sfci6sj2xpd29bng7q1lm3-sqlite-web-0.3.5/lib  /nix/store/wwz3rxv8q5sfci6sj2xpd29bng7q1lm3-sqlite-web-0.3.5/bin
patching script interpreter paths in /nix/store/wwz3rxv8q5sfci6sj2xpd29bng7q1lm3-sqlite-web-0.3.5
checking for references to /build in /nix/store/wwz3rxv8q5sfci6sj2xpd29bng7q1lm3-sqlite-web-0.3.5...
wrapping `/nix/store/wwz3rxv8q5sfci6sj2xpd29bng7q1lm3-sqlite-web-0.3.5/bin/sqlite_web'...
/nix/store/zfpfsfzpbv3cl2yz0kfyafbgirzdhfk9-sqlite-web-0.3.5
/nix/store/wwz3rxv8q5sfci6sj2xpd29bng7q1lm3-sqlite-web-0.3.5
```
