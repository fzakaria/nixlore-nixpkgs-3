From: "steeleprice" <steeleprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start X11 in Hyper-V VM because "no screen detected"
Date: Fri, 08 Nov 2019 16:29:34 +0000
Message-ID: <57290.c551896026@nixpkgs.nixlore.dev>
In-Reply-To: <57290@nixpkgs.nixlore.dev>
References: <57290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57290#issuecomment-551896026
X-GitHub-Login: steeleprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does indeed work as a workaround to the problem still in 19.09.  Is this a result of detection from [nixos/modules/virtualisation/hyperv-guest.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/hyperv-guest.nix) ?

I believe that would be the right location for the change as Home Manager doesn't seem to be the right place to put this, it should be the result of detection.
