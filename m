From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Sat, 11 Aug 2018 20:15:34 +0000
Message-ID: <44186.c412299037@nixpkgs.nixlore.dev>
In-Reply-To: <44186@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#issuecomment-412299037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44186&attempt_id=ad798458-8ba0-434d-af4b-1f008d2606c3)

Attempted: xcbuild

Partial log (click to expand)
```
copying path '/nix/store/l492nxz6bv0zscg0wm35rk7jzpwj334i-unifdef-2.6' from 'https://cache.nixos.org'...
building '/nix/store/x15f7kr2zj0w33984fw2p8md7jcq9d79-Toolchains.drv'...
building '/nix/store/y787wi6fbdypk9i88ckvmmx07sdhhgdq-SDKs.drv'...
building '/nix/store/zi78wnmyka9636yrp5h3nbdzbks7j23r-Platforms.drv'...
building '/nix/store/sqi3frasnr6z6y8irv4k5c9rk5lf91qy-xcrun.drv'...
building '/nix/store/mqikjpawkqdwk2i41rc9zy7d763v27dg-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/c3izn67xpfzgv8sn3h0xkbcsmg1z2grj-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/c3izn67xpfzgv8sn3h0xkbcsmg1z2grj-xcodebuild-0.1.2-pre
checking for references to /build in /nix/store/c3izn67xpfzgv8sn3h0xkbcsmg1z2grj-xcodebuild-0.1.2-pre...
/nix/store/c3izn67xpfzgv8sn3h0xkbcsmg1z2grj-xcodebuild-0.1.2-pre
```
