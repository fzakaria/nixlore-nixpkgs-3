From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install xmonad and xmobar due to GHC errors
Date: Mon, 26 Jan 2015 19:47:20 +0000
Message-ID: <5980.c71524734@nixpkgs.nixlore.dev>
In-Reply-To: <5980@nixpkgs.nixlore.dev>
References: <5980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5980#issuecomment-71524734
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems weird to require a GC in a nix world. Is that just a precaution? If you have a pure nix-shell that doesn't refer to the old packages, the new Haskell/Xmonad/Xmobar world should not know anything about them, right?
