From: "JonnyHaystack" <JonnyHaystack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install polybar with i3 support using `--arg i3Support`
Date: Thu, 23 May 2019 15:47:58 +0000
Message-ID: <61724.c495275542@nixpkgs.nixlore.dev>
In-Reply-To: <61724@nixpkgs.nixlore.dev>
References: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724#issuecomment-495275542
X-GitHub-Login: JonnyHaystack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danielakhterov I have no idea why --arg is failing
> @JonnyHaystack Does it install correctly if you use an overlay instead of editing random files, for example make a file called `~/.config/nixpkgs/overlays/polybar.nix` and put in
> 
> ```
> self: super:
> { polybar = super.polybar.override { i3Support = true; pulseSupport = true; }; }
> ```
> 
> On a side note this is probably the best way to install an overridden package with nix-env

Exact same problem :cry: 

May I see the build output that either of you get?
