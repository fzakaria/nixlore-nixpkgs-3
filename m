From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: fix build on darwin
Date: Sat, 03 Nov 2018 15:45:07 +0000
Message-ID: <49694.c435597578@nixpkgs.nixlore.dev>
In-Reply-To: <49694@nixpkgs.nixlore.dev>
References: <49694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49694#issuecomment-435597578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49694&attempt_id=c832af66-b1f3-4a52-937b-66c7d88ef6c7)

Attempted: alacritty

Partial log (click to expand)
```
these paths will be fetched (5.58 MiB download, 34.43 MiB unpacked):
  /nix/store/bd9ny3y2m3z375gpkycj97q2f6wc12d8-alacritty-unstable-0.2.1-terminfo
  /nix/store/h7vkcnfy76acf38f0znn3pd7mbmhv9k3-alacritty-unstable-0.2.1
  /nix/store/kvadmbyjd8lg86rz29b1w8n7vzhd9akn-xclip-0.13
copying path '/nix/store/bd9ny3y2m3z375gpkycj97q2f6wc12d8-alacritty-unstable-0.2.1-terminfo' from 'https://cache.nixos.org'...
copying path '/nix/store/kvadmbyjd8lg86rz29b1w8n7vzhd9akn-xclip-0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/h7vkcnfy76acf38f0znn3pd7mbmhv9k3-alacritty-unstable-0.2.1' from 'https://cache.nixos.org'...
/nix/store/h7vkcnfy76acf38f0znn3pd7mbmhv9k3-alacritty-unstable-0.2.1
```
