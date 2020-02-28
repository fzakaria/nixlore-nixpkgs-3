From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] python37Packages.starlette: 0.13 -> 0.12.9
Date: Fri, 28 Feb 2020 01:17:05 +0000
Message-ID: <81055.c592260951@nixpkgs.nixlore.dev>
In-Reply-To: <81055@nixpkgs.nixlore.dev>
References: <81055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81055#issuecomment-592260951
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I fix on master and then cherry-pick to release-20.03? I'm not sure how to handle this.

Yes, see the backport section of [CONTRIBUTING.MD](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes).

This PR is still good: we can just switch the target branch. There problem are your other two PR, which should have been made against master: #81041 #81043. I was really conviced they were backports; I should have been more careful. 

I'm not sure what to do now, @jonringer is it acceptable to cherry-pick in the opposite direction just for this time?
