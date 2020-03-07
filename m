From: "DanielFabian" <DanielFabian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy390 causes a collision
Date: Sat, 07 Mar 2020 14:25:42 +0000
Message-ID: <81933.c596093751@nixpkgs.nixlore.dev>
In-Reply-To: <81933@nixpkgs.nixlore.dev>
References: <81933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81933#issuecomment-596093751
X-GitHub-Login: DanielFabian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this `bumblebee` setting is causing it:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/bumblebee.nix#L58
