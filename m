From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Mon, 26 Nov 2018 09:08:49 +0000
Message-ID: <50976.c441566786@nixpkgs.nixlore.dev>
In-Reply-To: <50976@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#issuecomment-441566786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50976&attempt_id=7f885cb3-fae9-49b0-a9fb-d25f69492dc0)

Attempted: slang

Partial log (click to expand)
```
cannot build derivation '/nix/store/q3gwc91h86yyy4ys70rrp0ca69lnjbiv-cctools-binutils-darwin-wrapper.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/z2lfrq3dv13gq1c1fkbca1x4fw79igk3-libkrb5-1.15.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wr98xw08ssdpbchmhi7871cks004w6s0-clang-wrapper-5.0.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1kg4pi9ymhj3bvb1asjh85v8blcfxd3v-curl-7.62.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/w6ckf8k7iaz5ws675pynhaq4n89b930b-swift-corefoundation.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/sijmp11f8rsv5bxf250qiqvbkmzqjv7g-stdenv-darwin.drv': 24 dependencies couldn't be built
cannot build derivation '/nix/store/wimfy49zi4bv4hp6j7p0rqfcxbbi4h1l-libpng-apng-1.6.35.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y4392m7jllwnhirg8z9f6azc9y0r3w60-readline-6.3p08.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9lr6dl2niqs1lxbqa2ag8ism0qhg3vm8-slang-2.3.2.drv': 7 dependencies couldn't be built
error: build of '/nix/store/9lr6dl2niqs1lxbqa2ag8ism0qhg3vm8-slang-2.3.2.drv' failed
```
