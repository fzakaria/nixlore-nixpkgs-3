From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taffybar/Haskell GI packages broken
Date: Sun, 13 Sep 2020 16:32:51 +0000
Message-ID: <63500.c691693735@nixpkgs.nixlore.dev>
In-Reply-To: <63500@nixpkgs.nixlore.dev>
References: <63500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63500#issuecomment-691693735
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what needs to be done for this to make it into 20.09?
I pulled some [changes](https://github.com/meck/meck-xmonad/blob/8f2c9a5c10d2fd38e0dc6e8eb3b7386884faadcd/overlay.nix) from @meck, and am able to build, but am still encountering issues with my [xmonad-contrib override](https://github.com/evanjs/nixos_cfg/blob/a9501a721b68934f47385ebc204cd30d198fde0b/overlays/haskell/overlay.nix#L63), and would love to see this fixed in-tree.

Thanks guys!
