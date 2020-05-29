From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keeps suspending on unstable
Date: Fri, 29 May 2020 20:50:57 +0000
Message-ID: <42053.c636186499@nixpkgs.nixlore.dev>
In-Reply-To: <42053@nixpkgs.nixlore.dev>
References: <42053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-636186499
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting
> 
> ```nix
> services.xserver.displayManager.gdm.autoSuspend = false;
> ```
> 
> should fix this until upstream sorts this out with a proper interface.

That does exactly nothing for me on current unstable. Still suspends after 20 min if not logged in.
