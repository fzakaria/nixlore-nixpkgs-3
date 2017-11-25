From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: Use hard- instead of symbol-linking
Date: Sat, 25 Nov 2017 11:59:29 +0000
Message-ID: <31560.c346936252@nixpkgs.nixlore.dev>
In-Reply-To: <31560@nixpkgs.nixlore.dev>
References: <31560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31560#issuecomment-346936252
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh My bad, I did not expect staging to be merged to master so soon. But please, configure git with `git config --global merge.ff false` (and `git config --global pull.rebase true`), or at least use `git merge --no-ff` when merging `staging` into `master`, or it messes up the first-parent history and the history tree of the repository. (This effect was described [here](http://devblog.nestoria.com/post/98892582763/maintaining-a-consistent-linear-history-for-git) and [here](https://developer.atlassian.com/blog/2016/04/stop-foxtrots-now/).) I have almost recovered the proper history in fbbda41e05d89325baaefef6fd0a420a1c365d7e.
