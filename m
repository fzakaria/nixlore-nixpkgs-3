From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport tor-browser-bundle-bin minor update
Date: Sun, 07 Oct 2018 18:04:09 +0000
Message-ID: <48014.c427673630@nixpkgs.nixlore.dev>
In-Reply-To: <48014@nixpkgs.nixlore.dev>
References: <48014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48014#issuecomment-427673630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48014&attempt_id=78c99ba4-6531-4878-a871-e7d29b1190c9)

Attempted: torbrowser

Partial log (click to expand)
```
copying path '/nix/store/y1g7cvczk10q6bg9144xjrp9wkrn3l14-gtk+3-3.22.30' from 'https://cache.nixos.org'...
building '/nix/store/grwz6d9cajx1km0wjn8n08h0wmqf3ivd-tor-browser-bundle-bin-8.0.2.drv'...
/nix/store/s73gcfjglmq3zq0hbciwd6pnb9y788x6-tor-browser-bundle-bin-8.0.2/share/tor-browser /build
Setting ELF interpreter on firefox.real ...
warning: working around a Linux kernel bug by creating a hole of 4096 bytes in ‘firefox.real’
Setting ELF interpreter on TorBrowser/Tor/tor ...
warning: working around a Linux kernel bug by creating a hole of 2113536 bytes in ‘TorBrowser/Tor/tor’
Checking bundled Tor ...
Checking tor-browser wrapper ...
/nix/store/s73gcfjglmq3zq0hbciwd6pnb9y788x6-tor-browser-bundle-bin-8.0.2
```
