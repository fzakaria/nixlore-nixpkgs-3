From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Thu, 22 Nov 2018 08:30:17 +0000
Message-ID: <50851.c440951106@nixpkgs.nixlore.dev>
In-Reply-To: <50851@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#issuecomment-440951106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50851&attempt_id=c77c055c-1b24-4ce3-bff4-e99ca023517e)

Attempted: mindforger

Partial log (click to expand)
```
shrinking /nix/store/cqp878bdndzvpphl0qqkfr2h2m75b6y5-mindforger-1.48.2/bin/mindforger
gzipping man pages under /nix/store/cqp878bdndzvpphl0qqkfr2h2m75b6y5-mindforger-1.48.2/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cqp878bdndzvpphl0qqkfr2h2m75b6y5-mindforger-1.48.2/lib  /nix/store/cqp878bdndzvpphl0qqkfr2h2m75b6y5-mindforger-1.48.2/bin
patching script interpreter paths in /nix/store/cqp878bdndzvpphl0qqkfr2h2m75b6y5-mindforger-1.48.2
checking for references to /build in /nix/store/cqp878bdndzvpphl0qqkfr2h2m75b6y5-mindforger-1.48.2...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/cqp878bdndzvpphl0qqkfr2h2m75b6y5-mindforger-1.48.2
```
