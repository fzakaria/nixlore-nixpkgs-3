From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: give hint how to rebase on master
Date: Fri, 23 Sep 2016 16:04:39 +0000
Message-ID: <18695.c249233261@nixpkgs.nixlore.dev>
In-Reply-To: <18695@nixpkgs.nixlore.dev>
References: <18695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18695#issuecomment-249233261
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So write first `git rebase master` but note that this only works when you've branched from master. If, however, you are on a release, then because .... that won't work and you need <the more complicated rebase>. That way, one that isn't too familiar with `git rebase` has a better idea what he or she is doing and why.
