From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: give hint how to rebase on master
Date: Mon, 19 Sep 2016 10:34:42 +0000
Message-ID: <18695.c247960098@nixpkgs.nixlore.dev>
In-Reply-To: <18695@nixpkgs.nixlore.dev>
References: <18695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18695#issuecomment-247960098
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that if you are on a release branch and you do just git rebase master you will also rebase all the commits that were in that release branch but not on master.

Indeed, that make sense with the previous part of the documentation.

A few nitpicks:
- Where 0998212 is the commit of your current installation -> Where 0998212 is the upstream branch name or commit (As current installation commit and branch upstream commit / branch name might be different.)
- in your branche. -> in your branch.
- it might be worth to say that if the upstream branch is master, `git rebase master` is enough.
