From: "Legogris" <Legogris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.6.4 -> git-2020-01-16
Date: Fri, 24 Jan 2020 08:16:41 +0000
Message-ID: <77836.c578034174@nixpkgs.nixlore.dev>
In-Reply-To: <77836@nixpkgs.nixlore.dev>
References: <77836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77836#issuecomment-578034174
X-GitHub-Login: Legogris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe to ease merging this sooner, squash the commits to make the commit history nicer?
> 
> No idea how to do that. I'm just a basic git user.

You can do an interactive rebase: `$ git rebase -i origin/master` (or replace `origin` with whatever you named the upstream remote), `pick` the top commit and `squash` or `fixup` the rest, and it should combine all your changes in a single commit. After the fact you can also `git commit --amend` if you want to change the commit message of the latest commit.
