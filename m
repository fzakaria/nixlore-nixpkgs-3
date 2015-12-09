From: "paulkoerbitz" <paulkoerbitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start display-manager.service on LiveCD
Date: Wed, 09 Dec 2015 10:58:52 +0000
Message-ID: <10381.c163188694@nixpkgs.nixlore.dev>
In-Reply-To: <10381@nixpkgs.nixlore.dev>
References: <10381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10381#issuecomment-163188694
X-GitHub-Login: paulkoerbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add a datapoint:
I had the same issue on a MacBookPro12,1 (13", 2015 Retina) with the nixos graphical live cd (15.09.760.ba0d05c). 

The workaround indicated by @cstrahan (removing the `nomodeset` parameter on boot) fixed this for me.

I am fairly sure that I have a intel idris graphics card.
