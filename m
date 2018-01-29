From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add predictable-interface-names.nix
Date: Mon, 29 Jan 2018 02:42:01 +0000
Message-ID: <34305.c361125114@nixpkgs.nixlore.dev>
In-Reply-To: <34305@nixpkgs.nixlore.dev>
References: <34305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34305#issuecomment-361125114
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien It was just a matter of replacing `callTest` with `callSubTests`. 
Fixed up the test, squashed it with your wip commit and removed the wip label.

In my mind this one is good to go as soon as my comment about the drv/attribute names is resolved.

I do want one of the release managers to merge this as we touch release-critical infrastructure.
