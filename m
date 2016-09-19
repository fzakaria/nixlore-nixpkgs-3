From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: give hint how to rebase on master
Date: Mon, 19 Sep 2016 09:18:07 +0000
Message-ID: <18695.c247945574@nixpkgs.nixlore.dev>
In-Reply-To: <18695@nixpkgs.nixlore.dev>
References: <18695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18695#issuecomment-247945574
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that if you are on a release branch and you do just `git rebase master` you will also rebase all the commits that were in that release branch but not on master.
