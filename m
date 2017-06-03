From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: clarify building-nixos CD/DVD instructions
Date: Sat, 03 Jun 2017 01:17:21 +0000
Message-ID: <26341.c305940670@nixpkgs.nixlore.dev>
In-Reply-To: <26341@nixpkgs.nixlore.dev>
References: <26341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26341#issuecomment-305940670
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great, thank you so much! I think it makes sense to  use the more common `-I` method  of specifying  the config in the docs, despite both methods working correctly.

 - [x] great commit message, thank you for reading the CONTRIBUTING doc so carefully
 - [x] I quite like that you started with cloning the repo, as someone following these instructions are quite likely new users.
 - [x] great job finding and correcting the docs. A lot of people seem to have trouble with docbook, I'm glad you made it through.

Typically contributions start by going to the `master` branch  and then are cherry-picked to the release branch. This time, I've applied your commit to master (4bee34dcc5e6886aac8c868410f12a670da03062) and cherry-picked it to the release (f82bbc904d460842c651ceb63e253092b25dfead). Next time though, please open the PR against master and ask in the issue to have it cherry-picked to stable.

Thank you again for such a wonderful first contribution, I look forward to your second!
