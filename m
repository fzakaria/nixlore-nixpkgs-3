From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add MAINTAINERS file + associated policy / tools
Date: Sat, 23 Apr 2016 13:22:49 +0000
Message-ID: <13602.c213742425@nixpkgs.nixlore.dev>
In-Reply-To: <13602@nixpkgs.nixlore.dev>
References: <13602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13602#issuecomment-213742425
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 .  The goal of having such maintainer file is exactly to prevent the reverts we all experienced.  If nobody is responsible by owning parts of the code, the nobody is accountable for fixing it.  Which means that things could remain broken for ages, and would never be fixed by anybody.

This is for this reasons that packages have a maintainer fields, such that we can know who to contact if there is an issue.  This file is supposed to serve the same purpose, which means that we would know who to contact if there is an issue.

Now, when you are responsible of some code, you have to make sure it behaves correctly.  This means that if somebody comes behind you and does some changes, you might not understand it, or you might understand it but feel that it does not go in the right direction.  These are some of the reasons why people are reverting code.

This maintainer file is here to make sure we know who to ask, and that we agree and discuss these issues ahead, and not after the fact.

> […] so that NixOS can be recognized as an open project.

That's funny that you phrase it that way, because the https://www.openproject.org/ domain is the home of an open source management project.
