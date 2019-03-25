From: "marler8997" <marler8997@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: init as package
Date: Mon, 25 Mar 2019 15:51:52 +0000
Message-ID: <48122.c476258554@nixpkgs.nixlore.dev>
In-Reply-To: <48122@nixpkgs.nixlore.dev>
References: <48122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48122#issuecomment-476258554
X-GitHub-Login: marler8997
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tips, I didn't know about kexec I'll have to learn about that one.

So `nixos-generate-config` is still in nixpkgs, it's just not a top-level entry anymore.  Seems odd to a new Nix user like me.  I would think the reason not to put a tool in the top-level attribute set would be if it had a name that could clash...but `nixos-generate-config` is pretty explicit.
