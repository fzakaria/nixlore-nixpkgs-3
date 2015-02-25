From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Wed, 25 Feb 2015 18:24:28 +0000
Message-ID: <6539.c76023459@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-76023459
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rushmorem the idea of `git` prefix comes from the point that the program isn't `stable` as we can understand it. So `git` prefix tells us that this pkg is from bleeding edge sources. We can see the same situation in `AUR`. And dates tell us when was this pkg fetched from a source.
Why I'm so into dashes - because we can definetly say that it's a date and easily parse it by ourselves. _Parses friendliness_ - oh, let's write as easy as we can, just to be sure we won't have bugs! That's stupidity, IMO. The dashes and non-dashes parsers are gonna be epsilon different :smile:
