From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.12.0 -> 0.13.0
Date: Thu, 29 Sep 2016 12:16:51 +0000
Message-ID: <19074.c250449786@nixpkgs.nixlore.dev>
In-Reply-To: <19074@nixpkgs.nixlore.dev>
References: <19074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19074#issuecomment-250449786
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to make a new pull request, when you force-push it will replace all the old commits in the pull request. This is useful when you fix review comments, for example. You can then amend the existing commits as necessary and force push the fixed branch.

But please make a comment in a pull request whenever you force push your branch since otherwise people might unknowingly have an old version of your branch checked out!
