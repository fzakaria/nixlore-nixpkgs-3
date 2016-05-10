From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot after upgrade and *none* of the 15 other versions work either
Date: Tue, 10 May 2016 03:27:20 +0000
Message-ID: <14789.c218050155@nixpkgs.nixlore.dev>
In-Reply-To: <14789@nixpkgs.nixlore.dev>
References: <14789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14789#issuecomment-218050155
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB To help with determining what caused the issue: did you make changes to your `/etc/nixos/` config to get it running again, or did you re-install from a 15.09 livecd as abbradar suggested? If the former, what did you change? If the latter, can you pastebin the contents of your `/etc/nixos/` files? 

Also, did you did the `nixos-rebuild switch --upgrade` the same day you posted about this issue?
