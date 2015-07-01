From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim: can't easily benefit from `services.xserver.startGnuPGAgent`
Date: Wed, 01 Jul 2015 04:40:27 +0000
Message-ID: <8538.c117432650@nixpkgs.nixlore.dev>
In-Reply-To: <8538@nixpkgs.nixlore.dev>
References: <8538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8538#issuecomment-117432650
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I've tried just calling `gpg-connect-agent updatestartuptty /bye` as a hotkey fired up by Xmonad (my window manager), and it still does not work.

So, the motivation behind me filing this bug in the first place is no longer there (as it's probably some quirky gpg-agent issue).

Not sure what to do with this issue --- feel free to close (although I suspect future Yubikey SSH + NixOS + Slim users might want to reopen it).
