From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrencode: 4.0.0 -> 4.0.1
Date: Wed, 06 Jun 2018 05:31:15 +0000
Message-ID: <41527.c394945007@nixpkgs.nixlore.dev>
In-Reply-To: <41527@nixpkgs.nixlore.dev>
References: <41527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41527#issuecomment-394945007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41527&attempt_id=2e6a773f-a6ac-42b3-b738-293720075d82)

Attempted: qrencode

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b6r4hmimplv6bb9c6hifz12fviffv7sy-qrencode-4.0.1
shrinking /nix/store/b6r4hmimplv6bb9c6hifz12fviffv7sy-qrencode-4.0.1/lib/libqrencode.so.4.0.1
shrinking /nix/store/b6r4hmimplv6bb9c6hifz12fviffv7sy-qrencode-4.0.1/bin/qrencode
gzipping man pages under /nix/store/b6r4hmimplv6bb9c6hifz12fviffv7sy-qrencode-4.0.1/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6r4hmimplv6bb9c6hifz12fviffv7sy-qrencode-4.0.1/lib  /nix/store/b6r4hmimplv6bb9c6hifz12fviffv7sy-qrencode-4.0.1/bin
patching script interpreter paths in /nix/store/b6r4hmimplv6bb9c6hifz12fviffv7sy-qrencode-4.0.1
checking for references to /build in /nix/store/b6r4hmimplv6bb9c6hifz12fviffv7sy-qrencode-4.0.1...
/nix/store/b6r4hmimplv6bb9c6hifz12fviffv7sy-qrencode-4.0.1
```
