From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Fri, 04 May 2018 00:20:26 +0000
Message-ID: <39940.c386474841@nixpkgs.nixlore.dev>
In-Reply-To: <39940@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#issuecomment-386474841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39940&attempt_id=1cd66889-0b9a-4344-8426-d813ae71ea98)

Attempted: darwin.ICU, gettext, stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/sismm6b5kwa9jf5f9vaslm6c18bd9xdl-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0qkl01g1my1x9ydrr9s11a0v1xna0vn6-autoconf-2.69.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1cnyrg9ki6nq2vfgcd0x0s79fsywlssv-gettext-0.19.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gwh4yic4bqh0y4114xidq61jsw9p0rhg-automake-1.16.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xaih0fhci8ji2c0mqqirgh2ligqp8dym-perl-gettext-1.07.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9sy3y4dvzgr8kgpgd3kwmh7cw5grzrwk-help2man-1.47.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/09ak1qrmig6m7933wpdjwfysbdrbfxba-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/z9saq6ic1iiqhzc2n5rcrq7jxdz4vkz7-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/qz2p1r8k0wacmqmf3hn80ila1nsxy6cv-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
error: build of '/nix/store/1cnyrg9ki6nq2vfgcd0x0s79fsywlssv-gettext-0.19.8.drv', '/nix/store/qz2p1r8k0wacmqmf3hn80ila1nsxy6cv-ICU-osx-10.10.5.drv', '/nix/store/xxywm51y4r56crmzcy0rkyplkn3idx9b-stdenv-darwin.drv' failed
```
