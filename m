From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: elevate privileges when necessary
Date: Wed, 15 May 2019 23:10:43 +0000
Message-ID: <57333.c492857101@nixpkgs.nixlore.dev>
In-Reply-To: <57333@nixpkgs.nixlore.dev>
References: <57333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57333#issuecomment-492857101
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually prefer the authors to do the squashing, as this makes PR commit hashes correspond to the ones being merged, and it also makes the author have to think about how it makes sense to combine the commits, regarding the scope and the commit message.

Squashing is done via interactive rebasing, then force pushing. So `git rebase -i HEAD~4` (because you have 4 commits) to open the interactive rebase which explains itself, and then `git push -f`. No need for a separate PR. It's also good to do this to up your git skills :P.
