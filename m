From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia proprietary legacy driver 304 fails on nixos-rebuild
Date: Wed, 31 May 2017 10:41:59 +0000
Message-ID: <26250.c305153731@nixpkgs.nixlore.dev>
In-Reply-To: <26250@nixpkgs.nixlore.dev>
References: <26250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26250#issuecomment-305153731
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Success! Although neither gdm (didn't even start X AFAIC) or sddm (complained about opengl version) worked.

lightdm managed to display the login screen though :)

OT: Oh what a joy to use nixos when testing such things.. (rollback etc.) I first installed ubuntu on this laptop and the proprietary drivers failed there too. Suddenly I'm completely stuck without a graphical environment. And the driver is configured through a graphical program on ubuntu.. (is obviously possible to configure it using CLI too)
