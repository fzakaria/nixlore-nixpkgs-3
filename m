From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove Xfce 4.12
Date: Sun, 15 Sep 2019 21:36:26 +0000
Message-ID: <68737.c531601534@nixpkgs.nixlore.dev>
In-Reply-To: <68737@nixpkgs.nixlore.dev>
References: <68737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68737#issuecomment-531601534
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There may be issues with the latest release, but it is a _stable_ release so they hopefully won't be blocking issues
> 
> That was the point I tried to argue, sorry for being unclear.
> What upstream guys say "stable" that means it has no issues on Linux they are using (Ubuntu or something).
> 
> 4.14 is stable now, but, for example, the start menu remembers full Nix Store paths.
> Once you run Chromium, it runs chromium-76. Then, after `nixos-rebuild` which supposes to upgrade `chromium` to -77, xfce start menu will still run chromium-76. After reboot it will still be chromium-76. And after garbage collection it will be a "file not found".
> 
> Of course we could consider issues like this non-blocking, but the very existence of nixos-specific issues is the reason to make difference between "upstream stable" and "nixos stable".

This issue appears to pop up frequently in Nix with application launchers.
We should probably report this upstream so it can be fixed, which component is this?. If we had more resources we could coordinate that upstream stable is nixos stable. But unfortunately, it appears that we lack the resources to have this maintained very well in NixOS (I can only contribute to this provisionally).
Attracting new maintainers and contributors is something I try to do to help this.
