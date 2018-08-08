From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpc-qt: 18.03 -> 18.08
Date: Wed, 08 Aug 2018 21:31:40 +0000
Message-ID: <44746.c411559234@nixpkgs.nixlore.dev>
In-Reply-To: <44746@nixpkgs.nixlore.dev>
References: <44746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44746#issuecomment-411559234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44746&attempt_id=aabffde4-5670-431f-b8b3-f3b9ba299e28)

Attempted: mpc-qt

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyc0f4xi7ahvph9yxkxxmcc3ycv5c7as-dconf-0.28.0-dev/lib
patching script interpreter paths in /nix/store/xyc0f4xi7ahvph9yxkxxmcc3ycv5c7as-dconf-0.28.0-dev
checking for references to /build in /nix/store/xyc0f4xi7ahvph9yxkxxmcc3ycv5c7as-dconf-0.28.0-dev...
cannot build derivation '/nix/store/qwrv9gdzbs2mmi3rzzyh02wpsxlsdl3j-qtbase-5.11.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pyk687ndfz5m7483n58wz1k1lsih0r21-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1fdhzvm1188f2sckjhwwiw6kiwm3ppi7-qttools-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hp03vzqlrmav340l4bhw0a59cq40qvbq-qtx11extras-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wj0jx2gp3h6jgp6i18rv6cia7qqhvkky-mpc-qt-18.08.drv': 3 dependencies couldn't be built
error: build of '/nix/store/wj0jx2gp3h6jgp6i18rv6cia7qqhvkky-mpc-qt-18.08.drv' failed
```
