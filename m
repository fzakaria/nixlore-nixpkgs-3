From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: 3.5 -> 4.0
Date: Sat, 31 Mar 2018 11:55:36 +0000
Message-ID: <38208.c377687852@nixpkgs.nixlore.dev>
In-Reply-To: <38208@nixpkgs.nixlore.dev>
References: <38208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38208#issuecomment-377687852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38208&attempt_id=4fe768ae-dd83-4130-8ee4-a03c22d0fbac)

Attempted: libtins

Partial log (click to expand)
```
-- Installing: /nix/store/izz1bkj35g5bb6kvqa5kqgb376xhardg-libtins-4.0/include/tins/sniffer.h
-- Installing: /nix/store/izz1bkj35g5bb6kvqa5kqgb376xhardg-libtins-4.0/include/tins/tcp_stream.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/izz1bkj35g5bb6kvqa5kqgb376xhardg-libtins-4.0
shrinking /nix/store/izz1bkj35g5bb6kvqa5kqgb376xhardg-libtins-4.0/lib/libtins.so.4.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/izz1bkj35g5bb6kvqa5kqgb376xhardg-libtins-4.0/lib
patching script interpreter paths in /nix/store/izz1bkj35g5bb6kvqa5kqgb376xhardg-libtins-4.0
checking for references to /build in /nix/store/izz1bkj35g5bb6kvqa5kqgb376xhardg-libtins-4.0...
/nix/store/izz1bkj35g5bb6kvqa5kqgb376xhardg-libtins-4.0
```
