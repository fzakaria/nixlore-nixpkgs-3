From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gp2c: 0.0.10 -> 0.0.10pl1
Date: Fri, 16 Mar 2018 20:00:11 +0000
Message-ID: <37194.c373828604@nixpkgs.nixlore.dev>
In-Reply-To: <37194@nixpkgs.nixlore.dev>
References: <37194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37194#issuecomment-373828604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37194&attempt_id=6628f552-ccd3-4aaa-a693-cc1cff7f977d)

Attempted: gp2c

Partial log (click to expand)
```
[4/114] Building CXX object CMakeFiles/poppler.dir/goo/GooTimer.cc.o
[5/114] Building CXX object CMakeFiles/poppler.dir/goo/gfile.cc.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/zsyd9208c9jbmx44wa98smsbk3i7n3v1-poppler-min-0.62.0.drv' failed with exit code 1
cannot build derivation '/nix/store/lsik8wwwqq2kn962cp3hq1gsybwwjaxk-texlive-bin-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nal9820wl7fxc9r2mg88wnw16x5vgr54-texlive-core-big.bin-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7ryan6fzimjdq5inq3fc6dy9slkw2gy7-texlive-combined-basic-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2fkk5cyddhh0wf1grfx3mqr8mnknfvqz-pari-2.9.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c19vgsz8xx502q0n9w8by8s789822247-gp2c-0.0.10pl1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c19vgsz8xx502q0n9w8by8s789822247-gp2c-0.0.10pl1.drv' failed
```
