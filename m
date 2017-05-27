From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbstripout: wrap the executable
Date: Sat, 27 May 2017 11:30:03 +0000
Message-ID: <26151.c304446323@nixpkgs.nixlore.dev>
In-Reply-To: <26151@nixpkgs.nixlore.dev>
References: <26151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26151#issuecomment-304446323
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. And you're right, I tested: if I added `nbstripout` to my `pkgs` in `configuration.nix`, the dependencies aren't added to my environment, only `nbstripout`. I did not know that there is such a difference to `nix-shell`.
