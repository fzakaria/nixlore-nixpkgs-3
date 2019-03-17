From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.arbtt: 0.10.1 -> 2019-01-27, dontCheck
Date: Sun, 17 Mar 2019 15:30:23 +0000
Message-ID: <57585.c473676499@nixpkgs.nixlore.dev>
In-Reply-To: <57585@nixpkgs.nixlore.dev>
References: <57585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57585#issuecomment-473676499
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks for the fix.

`arbtt` is still brocken on `release-19.03`. Do I see it right, that e98e4d21fa6744da13cd08fd4ebf585fdcdb19c2 cannot be backported to `release-19.03`? If yes, I'd try to submit a new PR with the necessary bits but without the problem of hidden future updates you described in https://github.com/NixOS/nixpkgs/pull/57585#discussion_r266206478.
