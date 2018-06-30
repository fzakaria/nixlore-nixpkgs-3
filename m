From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox: Adds more options to virtualbox-image.nix
Date: Sat, 30 Jun 2018 00:18:36 +0000
Message-ID: <42699.c401503429@nixpkgs.nixlore.dev>
In-Reply-To: <42699@nixpkgs.nixlore.dev>
References: <42699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42699#issuecomment-401503429
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build some custom NixOS VMs for a workshop using this, and it's really handy to be able to change those names so that I can have Hydra produce an OVA with a particular appliance name and filename.

Otherwise I have to create the OVA, then import it, change the name, and then export it again, which seems like a waste of time relative to just creating it with the name I want in the first place.
