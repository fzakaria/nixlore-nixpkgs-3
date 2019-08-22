From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nltk: 3.4.4 -> 3.4.5 (security)
Date: Thu, 22 Aug 2019 22:20:41 +0000
Message-ID: <67278.c524099901@nixpkgs.nixlore.dev>
In-Reply-To: <67278@nixpkgs.nixlore.dev>
References: <67278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67278#issuecomment-524099901
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`release-19.03` has 3.2.5.

From http://www.nltk.org/news.html it looks like it should be safe to upgrade to 3.4.5 (only api additions). Unless you have a reason not to backport it, I’ll do it shortly.
