From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install xmonad and xmobar due to GHC errors
Date: Mon, 26 Jan 2015 08:27:42 +0000
Message-ID: <5980.c71427347@nixpkgs.nixlore.dev>
In-Reply-To: <5980@nixpkgs.nixlore.dev>
References: <5980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5980#issuecomment-71427347
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to garbage-collect all Haskell related packages on your system and re-download them from scratch from Hydra to make sure that all the binaries fit together.
