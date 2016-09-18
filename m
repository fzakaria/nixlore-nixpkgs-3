From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: no package for YAZ toolkit (library)
Date: Sun, 18 Sep 2016 11:20:54 +0000
Message-ID: <18721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18721
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There is no package for the YAZ library.

> YAZ is a programmers’ toolkit supporting the development of Z39.50/SRW/SRU clients and servers.

[http://www.indexdata.com/yaz](http://www.indexdata.com/yaz)
### Prerequisites

`nix-shell -p stdenv libiconv libxslt libxml2 icu` seems to be sufficient.
Acquire source from github ([https://github.com/indexdata/yaz](https://github.com/indexdata/yaz)) or their website.
### Steps to Compile

See http://www.indexdata.com/yaz/doc/installation.unix.html#installation.source.unix

```
./configure
make
```

seems sufficient, but I am not familiar with the library.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18721
