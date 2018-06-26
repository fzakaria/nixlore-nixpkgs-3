From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Tue, 26 Jun 2018 23:54:35 +0000
Message-ID: <42631.c400498974@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400498974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=15939403-7623-4bb5-b971-427915d4aa67)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
shrinking /nix/store/p9x6g0851zqdxvr1a41qjrw0hdmbf5mz-tor-browser-unwrapped-7.5.5/lib/firefox-52.8.1/libnss3.so
shrinking /nix/store/p9x6g0851zqdxvr1a41qjrw0hdmbf5mz-tor-browser-unwrapped-7.5.5/lib/firefox-52.8.1/libnssutil3.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p9x6g0851zqdxvr1a41qjrw0hdmbf5mz-tor-browser-unwrapped-7.5.5/lib  /nix/store/p9x6g0851zqdxvr1a41qjrw0hdmbf5mz-tor-browser-unwrapped-7.5.5/bin
patching script interpreter paths in /nix/store/p9x6g0851zqdxvr1a41qjrw0hdmbf5mz-tor-browser-unwrapped-7.5.5
/nix/store/p9x6g0851zqdxvr1a41qjrw0hdmbf5mz-tor-browser-unwrapped-7.5.5/lib/firefox-52.8.1/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/p9x6g0851zqdxvr1a41qjrw0hdmbf5mz-tor-browser-unwrapped-7.5.5...
running install tests
Mozilla Firefox 52.8.1
/nix/store/p9x6g0851zqdxvr1a41qjrw0hdmbf5mz-tor-browser-unwrapped-7.5.5
```
