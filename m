From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove confuse (duplicate) and pommed (obsolete)
Date: Sun, 25 Nov 2018 18:24:23 +0000
Message-ID: <51036.c441461126@nixpkgs.nixlore.dev>
In-Reply-To: <51036@nixpkgs.nixlore.dev>
References: <51036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51036#issuecomment-441461126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51036&attempt_id=61e3b7c0-293d-416c-8dd6-869c45c1e565)

Attempted: udisks_glue, dispad, bmon

The following builds were skipped because they don't evaluate on aarch64-linux: xbursttools

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/v59w78aa7ysq92w0mvzjpifhgvqgkz9p-bmon-4.0
shrinking /nix/store/v59w78aa7ysq92w0mvzjpifhgvqgkz9p-bmon-4.0/bin/bmon
gzipping man pages under /nix/store/v59w78aa7ysq92w0mvzjpifhgvqgkz9p-bmon-4.0/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v59w78aa7ysq92w0mvzjpifhgvqgkz9p-bmon-4.0/bin
patching script interpreter paths in /nix/store/v59w78aa7ysq92w0mvzjpifhgvqgkz9p-bmon-4.0
checking for references to /build in /nix/store/v59w78aa7ysq92w0mvzjpifhgvqgkz9p-bmon-4.0...
/nix/store/2s46flj18wfb0iz2lz5y6zamq76a7hxp-udisks-glue-1.3.5
/nix/store/j28210q571h4rqbr9dhsa4qi75snxiwj-dispad-0.3.1
/nix/store/v59w78aa7ysq92w0mvzjpifhgvqgkz9p-bmon-4.0
```
