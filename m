From: "abueide" <abueide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runInLinuxVM combined with runCommand fails
Date: Wed, 07 Aug 2024 16:45:40 +0000
Message-ID: <16742.c2273892046@nixpkgs.nixlore.dev>
In-Reply-To: <16742@nixpkgs.nixlore.dev>
References: <16742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16742#issuecomment-2273892046
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is my issue trying to build a config with colmena & woodpecker inside of a podman (nixos/nix) container related?

```
[ERROR]   stderr) sourcing setup hook '/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh'
[ERROR]   stderr) sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
[ERROR]   stderr) Running phase: unpackPhase
[ERROR]   stderr) variable $src or $srcs should point to the source
[ERROR]   stderr) error: builder for '/nix/store/3yq8mb64gh3442ynb9w5h42f1xwiwcl6-NetworkManager.conf.drv' failed with exit code 1
[ERROR]   stderr) copying path '/nix/store/mraajssb5jr055cxhfb2r3nb7qhv5ai7-tremor-unstable-2018-03-16' from 'https://cache.nixos.org'.../
[ERROR]   stderr) copying path '/nix/store/c4pbw3viwryy1kr2cswb1v02bs66bhim-udev-rules' from 'https://cache.nixos.org'.../
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/cwhbwid01xy1mysdch6mgyz8r69g5rfb-etc.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/cczdwbcpi5bbb8zcqv52adaw60p9mlb9-nixos-system-nhqih-misc-24.11pre-git.drv' failed to build
[ERROR]  failure) Child process exited with error code: 100
[ERROR] -----
[ERROR] Operation failed with error: Child process exited with error code: 100
Hint: Backtrace available - Use `RUST_BACKTRACE=1` environment variable to display a backtrace
```
