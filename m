From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-reporter: init at 2.0.1
Date: Fri, 06 Apr 2018 15:28:36 +0000
Message-ID: <38514.c379289132@nixpkgs.nixlore.dev>
In-Reply-To: <38514@nixpkgs.nixlore.dev>
References: <38514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38514#issuecomment-379289132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38514&attempt_id=e3a812b2-e7c3-44c2-83cc-3115f8a075c0)

Attempted: grafana_reporter

Partial log (click to expand)
```
shrinking /nix/store/vg17v8gfx3pvh1k7fxv5ax9mbb9y1gj3-reporter-2.0.1-bin/bin/.grafana-reporter-wrapped
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vg17v8gfx3pvh1k7fxv5ax9mbb9y1gj3-reporter-2.0.1-bin/bin
patching script interpreter paths in /nix/store/vg17v8gfx3pvh1k7fxv5ax9mbb9y1gj3-reporter-2.0.1-bin
checking for references to /tmp/nix-build-reporter-2.0.1.drv-0 in /nix/store/vg17v8gfx3pvh1k7fxv5ax9mbb9y1gj3-reporter-2.0.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/wzvbp8dwyv6ql7fnaa767lgqw2yigh9f-reporter-2.0.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/wzvbp8dwyv6ql7fnaa767lgqw2yigh9f-reporter-2.0.1
checking for references to /tmp/nix-build-reporter-2.0.1.drv-0 in /nix/store/wzvbp8dwyv6ql7fnaa767lgqw2yigh9f-reporter-2.0.1...
/nix/store/vg17v8gfx3pvh1k7fxv5ax9mbb9y1gj3-reporter-2.0.1-bin
```
