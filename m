From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grepcidr: Init at 2.0
Date: Thu, 19 Apr 2018 06:37:54 +0000
Message-ID: <38685.c382626928@nixpkgs.nixlore.dev>
In-Reply-To: <38685@nixpkgs.nixlore.dev>
References: <38685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38685#issuecomment-382626928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38685&attempt_id=1577159a-2159-4656-9cd2-466b67287628)

Attempted: grepcidr

Partial log (click to expand)
```
install -m 0644 grepcidr.1 /nix/store/v16gh3p117jdr7f6dwv0r9az5nsslhy1-grepcidr-2.0/share/man/man1/grepcidr.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v16gh3p117jdr7f6dwv0r9az5nsslhy1-grepcidr-2.0
shrinking /nix/store/v16gh3p117jdr7f6dwv0r9az5nsslhy1-grepcidr-2.0/bin/grepcidr
gzipping man pages under /nix/store/v16gh3p117jdr7f6dwv0r9az5nsslhy1-grepcidr-2.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v16gh3p117jdr7f6dwv0r9az5nsslhy1-grepcidr-2.0/bin
patching script interpreter paths in /nix/store/v16gh3p117jdr7f6dwv0r9az5nsslhy1-grepcidr-2.0
checking for references to /build in /nix/store/v16gh3p117jdr7f6dwv0r9az5nsslhy1-grepcidr-2.0...
/nix/store/v16gh3p117jdr7f6dwv0r9az5nsslhy1-grepcidr-2.0
```
