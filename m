From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: Add a doc output for the HTML and text files
Date: Mon, 18 May 2020 15:02:43 +0000
Message-ID: <86848.c630242436@nixpkgs.nixlore.dev>
In-Reply-To: <86848@nixpkgs.nixlore.dev>
References: <86848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86848#issuecomment-630242436
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens I applied your changes, feel free to squash the commits (the second one is only for reviewing).

> I like adding the git-doc attribute, at least that will show up in nix search git, no?

Yes, `git-doc` will now appear in `nix search git`.

> Let's add something to the changelog

I'm not sure if this change is important enough (mainly since it's difficult to filter the changelog for relevant entries), but I've added a short note anyway ;)
