From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yakuake: fix meta
Date: Sun, 22 Jul 2018 21:58:49 +0000
Message-ID: <43979.c406900075@nixpkgs.nixlore.dev>
In-Reply-To: <43979@nixpkgs.nixlore.dev>
References: <43979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43979#issuecomment-406900075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43979&attempt_id=52b3ae8b-a94a-4523-bc94-fd8dd2121de1)

Attempted: yakuake

Partial log (click to expand)
```
cannot build derivation '/nix/store/s4kk2yipa6mw3dqw0vhkb27cbrs49f93-kdelibs4support-5.48.0.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/w12qsa4scnnb9qcdvs6i01gfxgpymszl-konsole-18.04.3.drv': 15 dependencies couldn't be built
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_mir)
   Compiling rustc_typeck v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_typeck)
building of '/nix/store/qc43dfc0ch490vjyfadaw75q7wbhjhc0-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/s1fgb97wm3pvl5ji5jpl15jxvvirlvnv-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ri6lgjrmfl57x5gxygsrsy8wh15vl3hh-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lv8bainaj055v3i15ya0204gk5vjvbk2-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d676aqrp4slg1a9izpf83a0nillrvy7b-yakuake-3.0.5.drv': 8 dependencies couldn't be built
error: build of '/nix/store/d676aqrp4slg1a9izpf83a0nillrvy7b-yakuake-3.0.5.drv' failed
```
