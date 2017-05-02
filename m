From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efivar: 31 -> 30 (for 17.03)
Date: Tue, 02 May 2017 19:17:02 +0000
Message-ID: <25452.c298733423@nixpkgs.nixlore.dev>
In-Reply-To: <25452@nixpkgs.nixlore.dev>
References: <25452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25452#issuecomment-298733423
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you cherry-pick -x, you should do it from a commit that exists in the master branch. I guess the commit you used was from you previous PR, which I rebased on top of master, so it got a new commit id. So now the commit reference is invalid.

I can do the cherry-pick.
