From: "jackTaw88" <jackTaw88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5: could not find the qt platform plugin "cocoa" in ""
Date: Thu, 14 Feb 2019 19:47:09 +0000
Message-ID: <42893.c463766410@nixpkgs.nixlore.dev>
In-Reply-To: <42893@nixpkgs.nixlore.dev>
References: <42893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42893#issuecomment-463766410
X-GitHub-Login: jackTaw88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be clear, the fix for this is:
> 
> ```
> $ nix-env -iA nixpkgs.qt5.qtbase
> $ export XDG_DATA_DIRS=$HOME/.nix-profile/share:$XDG_DATA_DIRS
> ```
@matthewbauer will this issue bi fixed automatically? or should we type these commands?
