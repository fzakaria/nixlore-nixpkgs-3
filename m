From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{SC,sc}alendar: nullify to fix ofborg eval
Date: Tue, 26 Dec 2017 21:23:04 +0000
Message-ID: <33077.c354014578@nixpkgs.nixlore.dev>
In-Reply-To: <33077@nixpkgs.nixlore.dev>
References: <33077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33077#issuecomment-354014578
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, not so fast! I am 👎 on this change. `markBroken` is the way we've dealt with issues like this one for 3+ years, and I don't see why that should suddenly be illegal. As far as I am concerned, the source of the problem is the fact that the bot evaluates explicitly broken packages!

Neither https://github.com/NixOS/nixpkgs/commit/6e2df0aed83f79ff600f39060a32df6e2069837c nor this change should have made it into the package set!
