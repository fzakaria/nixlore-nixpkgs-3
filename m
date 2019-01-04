From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Fri, 04 Jan 2019 21:41:27 +0000
Message-ID: <51179.c451576796@nixpkgs.nixlore.dev>
In-Reply-To: <51179@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#issuecomment-451576796
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also okay with not packaging the application (at least until this is resolved), but perhaps @worldofpeace would be unhappy with that solution?

This is glom's docs on their cli tool https://glom.readthedocs.io/en/latest/cli.html
> glom’s CLI is still under construction. Definitely usable and useful, but glom is a library first, and if you’re reading this, the CLI should not be considered stable.

I honestly don't think it's that important at this point to have it as an application in `all-packages.nix`.
@Ma27 Any thoughts?
