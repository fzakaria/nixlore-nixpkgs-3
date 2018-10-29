From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser: 8.0.2 -> 8.0.3
Date: Mon, 29 Oct 2018 11:21:51 +0000
Message-ID: <49173.c433875086@nixpkgs.nixlore.dev>
In-Reply-To: <49173@nixpkgs.nixlore.dev>
References: <49173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49173#issuecomment-433875086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49173&attempt_id=9ccf9b74-02a7-416b-b303-9a421208adb1)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
shrinking /nix/store/xr7yg67061alr7dyjy5rmwjxkh29907p-tor-browser-unwrapped-8.0.3/lib/firefox/libssl3.so
shrinking /nix/store/xr7yg67061alr7dyjy5rmwjxkh29907p-tor-browser-unwrapped-8.0.3/lib/firefox/libsoftokn3.so
shrinking /nix/store/xr7yg67061alr7dyjy5rmwjxkh29907p-tor-browser-unwrapped-8.0.3/lib/firefox/pingsender
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xr7yg67061alr7dyjy5rmwjxkh29907p-tor-browser-unwrapped-8.0.3/lib  /nix/store/xr7yg67061alr7dyjy5rmwjxkh29907p-tor-browser-unwrapped-8.0.3/bin
patching script interpreter paths in /nix/store/xr7yg67061alr7dyjy5rmwjxkh29907p-tor-browser-unwrapped-8.0.3
checking for references to /build in /nix/store/xr7yg67061alr7dyjy5rmwjxkh29907p-tor-browser-unwrapped-8.0.3...
running install tests
Mozilla Firefox 60.3.0
/nix/store/xr7yg67061alr7dyjy5rmwjxkh29907p-tor-browser-unwrapped-8.0.3
```
