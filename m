From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notary: init at 0.5.1
Date: Fri, 12 Jan 2018 13:45:06 +0000
Message-ID: <32712.r88480140@nixpkgs.nixlore.dev>
In-Reply-To: <32712@nixpkgs.nixlore.dev>
References: <32712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32712#pullrequestreview-88480140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
stripping (with command strip and flags -S) in /nix/store/hilfzf1gsnmp6x5qqjlylyn8bwxijhcg-govers-20150109-3b5f175-bin/bin
patching script interpreter paths in /nix/store/hilfzf1gsnmp6x5qqjlylyn8bwxijhcg-govers-20150109-3b5f175-bin
checking for references to /build in /nix/store/hilfzf1gsnmp6x5qqjlylyn8bwxijhcg-govers-20150109-3b5f175-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/6p1c2v24bzdpk9mm0lhdhsdm53gv18w1-govers-20150109-3b5f175
strip is /nix/store/c6qj0j45xizkrx58i65j75a5ysmqhgrs-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6p1c2v24bzdpk9mm0lhdhsdm53gv18w1-govers-20150109-3b5f175
checking for references to /build in /nix/store/6p1c2v24bzdpk9mm0lhdhsdm53gv18w1-govers-20150109-3b5f175...
cannot build derivation '/nix/store/jm36qi30mz7z8hrwl2yb10qdzy01nvxd-notary-0.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jm36qi30mz7z8hrwl2yb10qdzy01nvxd-notary-0.4.3.drv' failed
```
