From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System git version suffix is not computed correctly when nixpkgs is a git worktree
Date: Tue, 21 Apr 2020 22:27:25 +0000
Message-ID: <48539.c617446053@nixpkgs.nixlore.dev>
In-Reply-To: <48539@nixpkgs.nixlore.dev>
References: <48539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48539#issuecomment-617446053
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I'm still pretty confused but your comment helped, I think. I finally deleted `.version-suffix` from the master branch directory and now they both seem to behave similarly and not have the git version as part of the system derivation name. And to confirm, the git rev in the build output I showed above is not actually the git commit at that point in time! It was possibly from the last time before I rebased on top of f0f040c! Anyway, that's what I'm telling myself because it makes sense.

Thanks for the reply @elseym !
