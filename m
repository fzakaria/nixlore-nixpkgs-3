From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.v4l2loopback: 0.9.1 -> 0.11.0
Date: Wed, 28 Mar 2018 20:28:17 +0000
Message-ID: <38015.c377025018@nixpkgs.nixlore.dev>
In-Reply-To: <38015@nixpkgs.nixlore.dev>
References: <38015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38015#issuecomment-377025018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38015&attempt_id=f9146325-39fc-41a0-9f72-2fb52a685bf9)

Attempted: linuxPackages_latest.v4l2loopback

Partial log (click to expand)
```
  INSTALL /build/source/v4l2loopback.ko
  DEPMOD  4.15.13
make[1]: Leaving directory '/nix/store/ymsfypdf6zq6b01gghphkzvw6np4ras4-linux-4.15.13-dev/lib/modules/4.15.13/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8mzbdvncmsmawv5988279ivh2lyip9y8-v4l2loopback-0.11.0-4.15.13
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8mzbdvncmsmawv5988279ivh2lyip9y8-v4l2loopback-0.11.0-4.15.13/lib
patching script interpreter paths in /nix/store/8mzbdvncmsmawv5988279ivh2lyip9y8-v4l2loopback-0.11.0-4.15.13
checking for references to /build in /nix/store/8mzbdvncmsmawv5988279ivh2lyip9y8-v4l2loopback-0.11.0-4.15.13...
/nix/store/8mzbdvncmsmawv5988279ivh2lyip9y8-v4l2loopback-0.11.0-4.15.13
```
