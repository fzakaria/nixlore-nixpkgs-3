From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Thu, 17 Dec 2026 21:25:44 +0000
Message-ID: <560364.c7821474381@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#issuecomment-7821474381
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Guelakais, please try to find a bit more kindness for your fellow contributor. It's a pity they didn't find your prior work first, but now that the two of you are talking, it seems like this PR has converged on a package implementation for mcap that shares the strengths of both of your approaches. That's a good thing!
> 
> @joe-saronic, perhaps you could extend @Guelakais a Co-authored-by: credit on the one commit in this PR where you substantially borrowed from their earlier PR? Then I can approve and merge this.
> 
> (@Guelakais, I assume that since both times @joe-saronic offered to add you to the maintainers attribute you didn't respond, that's not something you think should block us; but if that's wrong, speak up.)

Honestly, I believe my proposed solution was perfectly fair. Furthermore, his package is inferior because it includes features that are already marked as deprecated in the Git documentation. For example 'noneConeMode'. Not only is his package not "better," but it’s also more vulnerable. On top of that, his original package declaration was structured differently—I used `fetchFromGitHub`, while he used `fetchFromPyPI`. I built it directly from the Git source, whereas he pulled in a pre-built package. Honestly, this is ridiculous. He simply copied my code and is now telling me, "one of us will get merged first and the other can rebase.". What is it that you actually want from me? If @joe-saronic drops `nonConeMode`—since it’s deprecated—and declares 'sparse-checkout' to be his actual, substantive contribution, then fine by me. You won’t get any more willingness to compromise.
