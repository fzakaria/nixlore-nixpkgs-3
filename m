From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv; update to 1.13.9.5439
Date: Fri, 15 Feb 2019 23:23:23 +0000
Message-ID: <48506.c464244287@nixpkgs.nixlore.dev>
In-Reply-To: <48506@nixpkgs.nixlore.dev>
References: <48506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48506#issuecomment-464244287
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrew-d Some context from my *very* fuzzy recollection:
1. @yegortimoshenko had pushed some commits that I accidentally overwrote. It's been a while but I think it had to do with properly deprecating options I'd removed.
2. When I tried to reproduce it, I finally understood why there were concerns about this breaking people who were using the dataDir option previously, though I can't re-articulate them now.

Basically, I've been carrying this PR locally for months. I'd love to see it merged as well, but I need someone who uses dataDir option to weigh in, or I need someone with more weight to say that we can merge and deal with consequences later.
