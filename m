From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wire-desktop: Only blank window shown
Date: Sat, 23 Feb 2019 00:58:26 +0000
Message-ID: <56224.c466598394@nixpkgs.nixlore.dev>
In-Reply-To: <56224@nixpkgs.nixlore.dev>
References: <56224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56224#issuecomment-466598394
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw if you want to check if that fixed it you can do
```
nix run -f "https://github.com/NixOS/nixpkgs/archive/release-18.09.tar.gz" wire-desktop
```
