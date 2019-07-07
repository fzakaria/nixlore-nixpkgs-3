From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.15 -> 2.16.1
Date: Sun, 07 Jul 2019 06:10:52 +0000
Message-ID: <64398.c508974298@nixpkgs.nixlore.dev>
In-Reply-To: <64398@nixpkgs.nixlore.dev>
References: <64398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64398#issuecomment-508974298
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures on darwin.

```
make[1]: *** [Makefile:414: all-recursive] Error 1
make: *** [Makefile:370: all] Error 2
thread 'main' panicked at '
command did not execute successfully, got: exit code: 2

build script failed, must exit now', /private/tmp/nix-build-newsboat-2.16.1.drv-0/newsboat-2.16.1-vendor/gettext-sys/build.rs:251:5
note: Run with `RUST_BACKTRACE=1` environment variable to display a backtrace.

builder for '/nix/store/5g9lns62qx667j7khk3r55d0rkfyrwrf-newsboat-2.16.1.drv' failed with exit code 101
error: build of '/nix/store/5g9lns62qx667j7khk3r55d0rkfyrwrf-newsboat-2.16.1.drv' failed
```

- [X] reviewed the diff and commit messages
- [X] run nix-review without any failures
- [X] run and tested the binaries
