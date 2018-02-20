From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mikmod: 3.2.6 -> 3.2.8
Date: Tue, 20 Feb 2018 19:37:32 +0000
Message-ID: <35234.c367093879@nixpkgs.nixlore.dev>
In-Reply-To: <35234@nixpkgs.nixlore.dev>
References: <35234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35234#issuecomment-367093879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35234&attempt_id=3d4c9bf3-bf9f-4611-85df-2cf7d2ad1f58)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/mikmod-3.2.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8k146qs3wjv4fsyv9jqdz8h8ymapj3az-mikmod-3.2.8
shrinking /nix/store/8k146qs3wjv4fsyv9jqdz8h8ymapj3az-mikmod-3.2.8/bin/mikmod
gzipping man pages under /nix/store/8k146qs3wjv4fsyv9jqdz8h8ymapj3az-mikmod-3.2.8/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8k146qs3wjv4fsyv9jqdz8h8ymapj3az-mikmod-3.2.8/bin
patching script interpreter paths in /nix/store/8k146qs3wjv4fsyv9jqdz8h8ymapj3az-mikmod-3.2.8
checking for references to /build in /nix/store/8k146qs3wjv4fsyv9jqdz8h8ymapj3az-mikmod-3.2.8...
/nix/store/8k146qs3wjv4fsyv9jqdz8h8ymapj3az-mikmod-3.2.8
```
