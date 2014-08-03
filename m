From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't rebuild with the manual: "The manual appears to depend on the location of Nixpkgs" ...
Date: Sun, 03 Aug 2014 02:26:03 +0000
Message-ID: <1898.c50980271@nixpkgs.nixlore.dev>
In-Reply-To: <1898@nixpkgs.nixlore.dev>
References: <1898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1898#issuecomment-50980271
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgive me if this is a separate issue, but I'm getting the same error when trying to do a fresh install (nixos-install) as per the virtualbox directions (https://nixos.org/wiki/Installing_NixOS_in_a_VirtualBox_guest) and @vcunat 's point doesn't seem to apply, as said directory (or synlink) doesn't exist under / or /mnt. One note of interest is a previous install was aborted due to a non-functioning configuration.nix - I had deviated a bit from the directions to try and add a few custom software packages.

EDIT: interestingly, running nixos-install again (from the same terminal) worked
