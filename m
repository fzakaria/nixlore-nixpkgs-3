From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: 1.1.5 -> 1.1.6
Date: Sun, 08 Apr 2018 03:33:12 +0000
Message-ID: <38591.c379517168@nixpkgs.nixlore.dev>
In-Reply-To: <38591@nixpkgs.nixlore.dev>
References: <38591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38591#issuecomment-379517168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38591&attempt_id=b41a2e1f-7728-4041-ab61-986ec52a8f36)

Attempted: alsaLib

Partial log (click to expand)
```
shrinking /nix/store/37xgjr2ij3mvfrncywd23q2csnpbc1id-alsa-lib-1.1.6/bin/aserver
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/37xgjr2ij3mvfrncywd23q2csnpbc1id-alsa-lib-1.1.6/lib  /nix/store/37xgjr2ij3mvfrncywd23q2csnpbc1id-alsa-lib-1.1.6/bin
patching script interpreter paths in /nix/store/37xgjr2ij3mvfrncywd23q2csnpbc1id-alsa-lib-1.1.6
checking for references to /build in /nix/store/37xgjr2ij3mvfrncywd23q2csnpbc1id-alsa-lib-1.1.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/wf543bqik7yaf3akkd3pqi6iawzdnwf3-alsa-lib-1.1.6-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wf543bqik7yaf3akkd3pqi6iawzdnwf3-alsa-lib-1.1.6-dev/lib
patching script interpreter paths in /nix/store/wf543bqik7yaf3akkd3pqi6iawzdnwf3-alsa-lib-1.1.6-dev
checking for references to /build in /nix/store/wf543bqik7yaf3akkd3pqi6iawzdnwf3-alsa-lib-1.1.6-dev...
```
