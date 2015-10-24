From: "blueberry" <blueberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Sat, 24 Oct 2015 10:52:32 +0000
Message-ID: <9993.c150783991@nixpkgs.nixlore.dev>
In-Reply-To: <9993@nixpkgs.nixlore.dev>
References: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-150783991
X-GitHub-Login: blueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have ati_unfree drivers selected in configuration.nix, but glxinfo reports "direct rendering: no"
I suppose that the problem is in the incompatibility of catalyst and xorg-server 1.17.

I am confused: is my graphic card 3d capability is switched off or what?
Is there a way to switch it on? Can I select in my configuration.nix that xorg-server 1.16 should be used instead of 1.17?
