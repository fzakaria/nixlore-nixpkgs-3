From: "nuance" <nuance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Wed, 11 Dec 2019 17:52:29 +0000
Message-ID: <75079.c564658959@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-564658959
X-GitHub-Login: nuance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not running an xserver (this is a headless box), and `hardware.opengl.enable` and `services.xserver.enable` were unset.

I added the line `hardware.opengl.enable = true;` to my configuration.nix and can now run the previous shell w/out the shellHook definition.
