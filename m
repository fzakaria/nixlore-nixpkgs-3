From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: init at 2.10.1
Date: Mon, 20 Nov 2017 02:58:12 +0000
Message-ID: <31802.r77672567@nixpkgs.nixlore.dev>
In-Reply-To: <31802@nixpkgs.nixlore.dev>
References: <31802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31802#pullrequestreview-77672567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
ranlib libfilter.a
g++ -std=c++11 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR=\"/usr/local/share/locale\" -I/nix/store/9c0dxmn0ch9hbac2il4jk0g0hf2bg4h2-sqlite-3.21.0-dev/include -I/nix/store/5afp87hdnsw0a4b96i1iv6wcf455mhh6-curl-7.56.1-dev/include -I/nix/store/avkk0fxind45lzhc4khf6w3kzkvqflp5-libxml2-2.9.5-dev/include/libxml2 -I/include -I/nix/store/kxnwq950l1456w0zmsnv11bwfg9j31px-json-c-0.11/include/json-c -D_GNU_SOURCE -D_DEFAULT_SOURCE -I/nix/store/ks518vijnzqdzlvhf8da2szkn6xwdwg1-ncurses-6.0-20170902-dev/include -o newsbeuter.o -c newsbeuter.cpp
g++ -std=c++11 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR=\"/usr/local/share/locale\" -I/nix/store/9c0dxmn0ch9hbac2il4jk0g0hf2bg4h2-sqlite-3.21.0-dev/include -I/nix/store/5afp87hdnsw0a4b96i1iv6wcf455mhh6-curl-7.56.1-dev/include -I/nix/store/avkk0fxind45lzhc4khf6w3kzkvqflp5-libxml2-2.9.5-dev/include/libxml2 -I/include -I/nix/store/kxnwq950l1456w0zmsnv11bwfg9j31px-json-c-0.11/include/json-c -D_GNU_SOURCE -D_DEFAULT_SOURCE -I/nix/store/ks518vijnzqdzlvhf8da2szkn6xwdwg1-ncurses-6.0-20170902-dev/include -o src/cache.o -c src/cache.cpp
g++ -std=c++11 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR=\"/usr/local/share/locale\" -I/nix/store/9c0dxmn0ch9hbac2il4jk0g0hf2bg4h2-sqlite-3.21.0-dev/include -I/nix/store/5afp87hdnsw0a4b96i1iv6wcf455mhh6-curl-7.56.1-dev/include -I/nix/store/avkk0fxind45lzhc4khf6w3kzkvqflp5-libxml2-2.9.5-dev/include/libxml2 -I/include -I/nix/store/kxnwq950l1456w0zmsnv11bwfg9j31px-json-c-0.11/include/json-c -D_GNU_SOURCE -D_DEFAULT_SOURCE -I/nix/store/ks518vijnzqdzlvhf8da2szkn6xwdwg1-ncurses-6.0-20170902-dev/include -o src/htmlrenderer.o -c src/htmlrenderer.cpp
g++ -std=c++11 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR=\"/usr/local/share/locale\" -I/nix/store/9c0dxmn0ch9hbac2il4jk0g0hf2bg4h2-sqlite-3.21.0-dev/include -I/nix/store/5afp87hdnsw0a4b96i1iv6wcf455mhh6-curl-7.56.1-dev/include -I/nix/store/avkk0fxind45lzhc4khf6w3kzkvqflp5-libxml2-2.9.5-dev/include/libxml2 -I/include -I/nix/store/kxnwq950l1456w0zmsnv11bwfg9j31px-json-c-0.11/include/json-c -D_GNU_SOURCE -D_DEFAULT_SOURCE -I/nix/store/ks518vijnzqdzlvhf8da2szkn6xwdwg1-ncurses-6.0-20170902-dev/include -o src/urlreader.o -c src/urlreader.cpp
./txt2h.pl stfl/itemlist.stfl .stfl > stfl/itemlist.h
/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12/bin/bash: ./txt2h.pl: /usr/bin/env: bad interpreter: No such file or directory
make: *** [Makefile:115: stfl/itemlist.h] Error 126
builder for ‘/nix/store/fz6q9y4bl0ibj08nwigjxw469yrhfbbj-newsboat-2.10.1.drv’ failed with exit code 2
error: build of ‘/nix/store/fz6q9y4bl0ibj08nwigjxw469yrhfbbj-newsboat-2.10.1.drv’ failed
```
