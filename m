From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc_2: init at 2.6.1
Date: Wed, 09 Dec 2026 22:02:38 +0000
Message-ID: <411219.c7567258412@nixpkgs.nixlore.dev>
In-Reply-To: <411219@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219#issuecomment-7567258412
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209220238.1britY3tYqy8qDSHZsUccJQ1V5FOtP3qyAoDOINebAA@z>

> @SuperSandro2000 @qweered So, I’m a little unsure which direction to take here. Sharing a generic.nix between the two separate by-name directories triggers NPV-123. [The documented multi-version approach](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions) is to colocate both versions and expose them through all-packages.nix, but that seems to conflict with the preference to move away from all-packages.nix.
> 
> What should we prefer then? The documented multi-version approach, or should I keep both packages in by-name and implement mongoc_2 overriding mongoc attrs?

Up 😄
I would like to solve this and close the PR, there's https://github.com/NixOS/nixpkgs/pull/559872 waiting on this.
