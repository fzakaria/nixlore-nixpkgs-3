From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox: Adds more options to virtualbox-image.nix
Date: Sat, 30 Jun 2018 00:50:47 +0000
Message-ID: <42699.c401506018@nixpkgs.nixlore.dev>
In-Reply-To: <42699@nixpkgs.nixlore.dev>
References: <42699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42699#issuecomment-401506018
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also wanted to be able to have a particular filename for the output OVA without having to monkey around with things in a second step, and at that point I also figured I should probably be naming these derivations differently in the nix store.

If I didn't have a need / couldn't see a need to change the derivation name or filename, then I would have left them out :)

If folks don't want that kind of flexibility in this module then that's fine - I can just maintain my own copy of this file.  I just thought that if I wanted it that someone else might end up wanting it.
