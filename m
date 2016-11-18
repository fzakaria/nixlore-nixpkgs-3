From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot failing since update to linux-4.8 with grsecurity
Date: Fri, 18 Nov 2016 00:46:41 +0000
Message-ID: <20490.c261416471@nixpkgs.nixlore.dev>
In-Reply-To: <20490@nixpkgs.nixlore.dev>
References: <20490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20490#issuecomment-261416471
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacekitteh, does it?? Eek. I thought it would merge. If it does clobber it, what is the correct way to merge these things?

If it matters, as configured, grsec has always appeared to work (at least in terms of behaving itself properly in `paxtest` and such).

In any case, I think this part of the configuration isn't pertinent to this report -- I didn't change any configuration between the working system and the broken one, I just updated my nixpkgs repo and rebuilt.
