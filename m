From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport "Fix #18316 - Revert #14398, Using self prevent aliasing overriden packages"
Date: Fri, 23 Sep 2016 21:51:16 +0000
Message-ID: <18897.c249311140@nixpkgs.nixlore.dev>
In-Reply-To: <18897@nixpkgs.nixlore.dev>
References: <18897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18897#issuecomment-249311140
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp: There are still some users of `self.` in `all-packages.nix` (both in master and in release-16.09, when this PR is merged). I don't understand that "self" stuff, can you have a look and see if you got them all? (Or all of them _that you intended_.)
