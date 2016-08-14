From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce on environment.etc.*.source is broken
Date: Sun, 14 Aug 2016 17:15:57 +0000
Message-ID: <17237.c239685009@nixpkgs.nixlore.dev>
In-Reply-To: <17237@nixpkgs.nixlore.dev>
References: <17237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17237#issuecomment-239685009
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Honestly, I am not completely sure, because this would imply carrying the priority level as part of the value when one makes a definition.  Currently the definitions are not tied to the usage of option declarations that compose the nix expression of their definitions.  Thus merging these promess to be a nightmare and introduce more slow down.

I would prefer a documentation / convention order to approach this problem instead of a module system special case.  If you want to open a bug to make a default convention, I think this would be a good thing.
