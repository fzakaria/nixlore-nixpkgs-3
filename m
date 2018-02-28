From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 1.7.17 -> 1.8.8
Date: Wed, 28 Feb 2018 10:06:52 +0000
Message-ID: <35937.c369190188@nixpkgs.nixlore.dev>
In-Reply-To: <35937@nixpkgs.nixlore.dev>
References: <35937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35937#issuecomment-369190188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35937&attempt_id=3605272f-47ec-490a-9fc0-0ef14f32cbe8)

Partial log (click to expand)
```
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jmpd7rnpzrzk158vqxdqph4ify93cyyb-boost-1.66_0/lib
patching script interpreter paths in /nix/store/jmpd7rnpzrzk158vqxdqph4ify93cyyb-boost-1.66_0
checking for references to /build in /nix/store/jmpd7rnpzrzk158vqxdqph4ify93cyyb-boost-1.66_0...
shrinking RPATHs of ELF executables and libraries in /nix/store/4ccwpsf41g2apbk7i5l34wyhkxkfadjk-boost-1.66_0-dev
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/4ccwpsf41g2apbk7i5l34wyhkxkfadjk-boost-1.66_0-dev
checking for references to /build in /nix/store/4ccwpsf41g2apbk7i5l34wyhkxkfadjk-boost-1.66_0-dev...
cannot build derivation '/nix/store/5iskr8w143cq6jn5hk5fcr6r5n7g14ic-openimageio-1.8.8.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5iskr8w143cq6jn5hk5fcr6r5n7g14ic-openimageio-1.8.8.drv' failed
```
