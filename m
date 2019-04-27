From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: fix broken service, as well as some improvements
Date: Sat, 27 Apr 2019 16:14:15 +0000
Message-ID: <60019.c487298767@nixpkgs.nixlore.dev>
In-Reply-To: <60019@nixpkgs.nixlore.dev>
References: <60019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60019#issuecomment-487298767
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the NixOS modules system is composable enough so that one would be able to import `master`'s module for nzbget. If it works as expected, I would go against backporting this. Otherwise, it's not really scary, probably more rude than anything. Though I'm not sure how I'd like the precedent this would cause.
