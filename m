From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: py: Could not find a version that satisfies the requirement pluggy
Date: Wed, 06 Nov 2019 16:13:54 +0000
Message-ID: <60684.c550382342@nixpkgs.nixlore.dev>
In-Reply-To: <60684@nixpkgs.nixlore.dev>
References: <60684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60684#issuecomment-550382342
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to implement it a while back, but it turned out to be quite challenging to have a function that does this for all kinds of Python packages.

At least we should have consensus on how to generally do it.
Just today, I added a patch to remove constraints: https://github.com/NixOS/nixpkgs/pull/72886/files#diff-7e6548170f2f342c457792016f161fd1
