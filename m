From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: 52.8.0esr-7.5-1 -> 52.8.1esr-7.5-1
Date: Mon, 11 Jun 2018 21:46:48 +0000
Message-ID: <41851.c396397839@nixpkgs.nixlore.dev>
In-Reply-To: <41851@nixpkgs.nixlore.dev>
References: <41851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41851#issuecomment-396397839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41851&attempt_id=ee48f16d-0e61-4cb3-8773-91653c4fcd4b)

Attempted: tor-browser-unwrapped, firefoxPackages.tor-browser

Partial log (click to expand)
```
shrinking /nix/store/z9lprvfpkbr89hv9yzp97w60iv827f85-tor-browser-unwrapped-7.5.5/lib/firefox-52.8.1/libsoftokn3.so
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z9lprvfpkbr89hv9yzp97w60iv827f85-tor-browser-unwrapped-7.5.5/lib  /nix/store/z9lprvfpkbr89hv9yzp97w60iv827f85-tor-browser-unwrapped-7.5.5/bin
patching script interpreter paths in /nix/store/z9lprvfpkbr89hv9yzp97w60iv827f85-tor-browser-unwrapped-7.5.5
/nix/store/z9lprvfpkbr89hv9yzp97w60iv827f85-tor-browser-unwrapped-7.5.5/lib/firefox-52.8.1/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/z9lprvfpkbr89hv9yzp97w60iv827f85-tor-browser-unwrapped-7.5.5...
running install tests
Mozilla Firefox 52.8.1
/nix/store/z9lprvfpkbr89hv9yzp97w60iv827f85-tor-browser-unwrapped-7.5.5
/nix/store/z9lprvfpkbr89hv9yzp97w60iv827f85-tor-browser-unwrapped-7.5.5
```
