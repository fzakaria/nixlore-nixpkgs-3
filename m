From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: 7.2.0 -> 7.3.0
Date: Thu, 02 Apr 2020 16:47:50 +0000
Message-ID: <84080.c607962531@nixpkgs.nixlore.dev>
In-Reply-To: <84080@nixpkgs.nixlore.dev>
References: <84080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84080#issuecomment-607962531
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Should a cosmetic change of the code be in a separate commit?
> > 
> > 
> > It’s clear enough from the message what changed, I think. (And theres always `-w`)
> 
> It's not only about "what changed", but also because it makes `git revert`, `git blame` and `git bisect` less useful. So that's why usually in development it's considered as a bad practice.

I was just making it look like most other expressions. Which won't have much of an effect. You could argue that it should have been corrected on the initial commit.
