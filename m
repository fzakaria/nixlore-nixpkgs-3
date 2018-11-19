From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Mon, 19 Nov 2018 20:22:11 +0000
Message-ID: <50212.c440029230@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-440029230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=09dacd4f-b7ee-48b7-bcba-a5b714e9693d)

Attempted: pkgs.tests.cross.hello

Partial log (click to expand)
```
cannot build derivation '/nix/store/47xs7bkjic3vmmfb8qspc6f1jgcpx47d-hello-2.10-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/97zf2r181y6cjqifz2fxmz2wslmfdq84-test-hello-2.10-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
creating directory '/nix/store/yfqd4kg3jcj72xv83yqkcr555d6ylrbk-xextproto-7.3.0': No space left on device
copying path '/nix/store/nxwchjhd4y5rr732vjjpp4jpmj6mfhzx-xf86vidmodeproto-2.3.1' from 'https://nix-cache.s3.amazonaws.com'...
creating directory '/nix/store/nxwchjhd4y5rr732vjjpp4jpmj6mfhzx-xf86vidmodeproto-2.3.1': No space left on device
copying path '/nix/store/ffmwivqbnbzw2p42yqywz8pp8gkfgkss-xproto-7.0.31' from 'https://nix-cache.s3.amazonaws.com'...
creating directory '/nix/store/ffmwivqbnbzw2p42yqywz8pp8gkfgkss-xproto-7.0.31': No space left on device
copying path '/nix/store/xh42vn6irgl1cwhyzyq1a0jyd9aiwqnf-zlib-1.2.11' from 'https://nix-cache.s3.amazonaws.com'...
creating directory '/nix/store/xh42vn6irgl1cwhyzyq1a0jyd9aiwqnf-zlib-1.2.11': No space left on device
error: creating directory '/tmp/nix-build-android-ndk-r10e-linux-x86_64.zip.drv-0': No space left on device
```
