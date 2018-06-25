From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse not configurable on plasma 5.13
Date: Mon, 25 Jun 2018 08:36:06 +0000
Message-ID: <42548.c399875353@nixpkgs.nixlore.dev>
In-Reply-To: <42548@nixpkgs.nixlore.dev>
References: <42548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42548#issuecomment-399875353
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get any error while opening the mouse dialog.

I have: `services.xserver.libinput.enable = true;`. Does this maybe fixes the problem? If yes, we need to activate that automatically, if you enable plasma5.
