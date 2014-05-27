From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add three more Haskell expressions
Date: Tue, 27 May 2014 07:04:36 +0000
Message-ID: <2751.c44241674@nixpkgs.nixlore.dev>
In-Reply-To: <2751@nixpkgs.nixlore.dev>
References: <2751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2751#issuecomment-44241674
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not making the commits which is difficult.  You see, I have many pull requests in flight (11 at this moment).  To manage all of them, I use topgit.  topgit "exports" my local branches into single commits, rather than commit histories, so it's basically the nature of the tool that reduces my pull requests to a single commit always.

Perhaps there is a way to get topgit to produce branches for submission which contain linear histories rather than always a squashed commit; it's just not part of my workflow yet.
