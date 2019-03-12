From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Switch to 1.0
Date: Tue, 12 Mar 2019 21:52:46 +0000
Message-ID: <57414.c472195946@nixpkgs.nixlore.dev>
In-Reply-To: <57414@nixpkgs.nixlore.dev>
References: <57414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57414#issuecomment-472195946
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to avoid rebasing for now (that did not cause any conflicts because the relevant commit was already in my branch, automatic merging probably failed because the commit was cherry-picked and it couldn't find the correct common ancestor) because it makes reviewing the changes through GitHub harder (IMO). But it's ready to be merged via GitHub now and I've also squashed some commits (keeping two separate commits makes sense IMO to keep the history readable). The only final change was to drop the package option for now (~~I did not test this change yet~~ but I can do this tomorrow if no one beats me to it).

**Update**: I tested the changes again to be sure everything still works.
