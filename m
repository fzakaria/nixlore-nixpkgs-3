From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check: 0.11.0 -> 0.12.0
Date: Sun, 08 Apr 2018 07:06:31 +0000
Message-ID: <38598.c379526418@nixpkgs.nixlore.dev>
In-Reply-To: <38598@nixpkgs.nixlore.dev>
References: <38598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38598#issuecomment-379526418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38598&attempt_id=9288ff08-36e4-426a-b57b-87996b42993c)

Attempted: check

Partial log (click to expand)
```
cannot build derivation '/nix/store/7s8g02pkf3h1s0qw865sdrxcp4x7xpkq-apple-framework-IOKit.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vqjxp1kch7zl7dx6mch2m6scpxm0rnvg-apple-framework-NetFS.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9fsyq8d8rp99sqyy0wv0hhm24k08js9i-apple-framework-OpenDirectory.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9zzrbpy2s2agwx62ykhxvb7kl8l52b6w-apple-framework-CoreAudio.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/qzwf3akzq4l34nx5as6cb7vksfd356l5-apple-framework-DiskArbitration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bp3dfnc6vzss6nlnp8hmd0l2cgb1rm2n-apple-framework-Security.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/m30ny3qsa2k10ids4fr0yk3snwjvy1g0-apple-framework-ServiceManagement.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/s8w9akljdr6xsjzrkim448kw3mqgnayc-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/dpsmnjxhvinr12rx35l1asahmq5g3r1b-check-0.12.0.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/dpsmnjxhvinr12rx35l1asahmq5g3r1b-check-0.12.0.drv' failed
```
