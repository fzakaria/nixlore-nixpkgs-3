From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers/startx: init
Date: Thu, 04 Oct 2018 11:46:18 +0000
Message-ID: <47773.c426988428@nixpkgs.nixlore.dev>
In-Reply-To: <47773@nixpkgs.nixlore.dev>
References: <47773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47773#issuecomment-426988428
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks! I still think we need to merge #46396, though, `lightdm + xmonad` are still broken for me.

Will reusing `.xsession` script just work, can I just put `exec .xsession` in `.xinitrc`?

Why `displayManager.lightdm.enable = lib.mkForce false;`?
