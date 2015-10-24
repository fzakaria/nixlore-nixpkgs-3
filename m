From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Sat, 24 Oct 2015 12:09:15 +0000
Message-ID: <9993.c150803270@nixpkgs.nixlore.dev>
In-Reply-To: <9993@nixpkgs.nixlore.dev>
References: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-150803270
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use fglrxinfo for AMD proprietary drivers.

---- Dragan Djuric wrote ----

> I have ati_unfree drivers selected in configuration.nix, but glxinfo reports "direct rendering: no"
> I suppose that the problem is in the incompatibility of catalyst and xorg-server 1.17.
> 
> I am confused: is my graphic card 3d capability is switched off or what?
> Is there a way to switch it on? Can I select in my configuration.nix that xorg-server 1.16 should be used instead of 1.17?
> 
> —
> Reply to this email directly or view it on GitHub.￼
