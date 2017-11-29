From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.bitmap: init at 1.0.8
Date: Wed, 29 Nov 2017 04:38:04 +0000
Message-ID: <30837.c347750741@nixpkgs.nixlore.dev>
In-Reply-To: <30837@nixpkgs.nixlore.dev>
References: <30837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30837#issuecomment-347750741
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed this based on Eelco's response in https://nixos.org/nix-dev/2009-December/003656.html .

Bitmap has two color schemes, monochrome and colored. Since monochrome is the default, I have provided the colored version in the `bitmap-color` executable.

You may be also interested in another pixel editor called Aseprite.
