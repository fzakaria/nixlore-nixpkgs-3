From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-menu: init at 3.3.10
Date: Tue, 04 Sep 2018 02:11:04 +0000
Message-ID: <46022.c418220583@nixpkgs.nixlore.dev>
In-Reply-To: <46022@nixpkgs.nixlore.dev>
References: <46022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46022#issuecomment-418220583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46022&attempt_id=7da56ab8-dd95-433b-b0fc-cb75215a858b)

Attempted: deepin.deepin-terminal

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/jw2qwpmbnd2d7lnripcdsyxvimfwkszz.narinfo': HTTP error 503; retrying in 272 ms
warning: unable to download 'https://cache.nixos.org/jw2qwpmbnd2d7lnripcdsyxvimfwkszz.narinfo': HTTP error 503; retrying in 642 ms
warning: unable to download 'https://cache.nixos.org/jw2qwpmbnd2d7lnripcdsyxvimfwkszz.narinfo': HTTP error 503; retrying in 1070 ms
warning: unable to download 'https://cache.nixos.org/jw2qwpmbnd2d7lnripcdsyxvimfwkszz.narinfo': HTTP error 503; retrying in 2188 ms
warning: unable to download 'https://cache.nixos.org/jw2qwpmbnd2d7lnripcdsyxvimfwkszz.narinfo': HTTP error 503; retrying in 5444 ms
warning: unable to download 'https://cache.nixos.org/jw2qwpmbnd2d7lnripcdsyxvimfwkszz.narinfo': HTTP error 503; retrying in 9365 ms
warning: unable to download 'https://cache.nixos.org/jw2qwpmbnd2d7lnripcdsyxvimfwkszz.narinfo': HTTP error 503; retrying in 19868 ms
error: unable to download 'https://cache.nixos.org/jw2qwpmbnd2d7lnripcdsyxvimfwkszz.narinfo': HTTP error 503
```
