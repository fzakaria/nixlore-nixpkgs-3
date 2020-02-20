From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: really use ld.gold
Date: Thu, 20 Feb 2020 01:07:10 +0000
Message-ID: <80466.c588557491@nixpkgs.nixlore.dev>
In-Reply-To: <80466@nixpkgs.nixlore.dev>
References: <80466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80466#issuecomment-588557491
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamse Thanks for the explanation.

That all seems pretty reasonable.

This PR looks good to me, and the testing you've done sounds pretty good.  However, it would be nice to have someone like @matthewbauer / @Ericson2314 / @peti take a  look at this as well.

I guess it is entirely possible `ld.gold` was used at some point, and it was reverted on purpose, as opposed to it just being an oversight.  One of the three above would probably know about it if that is the case.
