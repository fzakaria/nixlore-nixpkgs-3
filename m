From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: 52.8.1esr-7.5-1 -> 52.9.0esr-7.5-2
Date: Mon, 02 Jul 2018 03:09:53 +0000
Message-ID: <42856.c401659526@nixpkgs.nixlore.dev>
In-Reply-To: <42856@nixpkgs.nixlore.dev>
References: <42856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42856#issuecomment-401659526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42856&attempt_id=e30d6da9-2782-4038-aa4b-f5340eb7b192)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
shrinking /nix/store/pph7vprmj4927m97pkf3w6sg7an6wq7c-tor-browser-unwrapped-7.5.6/lib/firefox-52.9.0/libnssutil3.so
shrinking /nix/store/pph7vprmj4927m97pkf3w6sg7an6wq7c-tor-browser-unwrapped-7.5.6/lib/firefox-52.9.0/firefox-bin
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pph7vprmj4927m97pkf3w6sg7an6wq7c-tor-browser-unwrapped-7.5.6/lib  /nix/store/pph7vprmj4927m97pkf3w6sg7an6wq7c-tor-browser-unwrapped-7.5.6/bin
patching script interpreter paths in /nix/store/pph7vprmj4927m97pkf3w6sg7an6wq7c-tor-browser-unwrapped-7.5.6
/nix/store/pph7vprmj4927m97pkf3w6sg7an6wq7c-tor-browser-unwrapped-7.5.6/lib/firefox-52.9.0/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pph7vprmj4927m97pkf3w6sg7an6wq7c-tor-browser-unwrapped-7.5.6...
running install tests
Mozilla Firefox 52.9.0
/nix/store/pph7vprmj4927m97pkf3w6sg7an6wq7c-tor-browser-unwrapped-7.5.6
```
