From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Sat, 05 Aug 2017 18:47:11 +0000
Message-ID: <27935.c320463163@nixpkgs.nixlore.dev>
In-Reply-To: <27935@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#issuecomment-320463163
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Standardizing on a single "hardened" config sounds like a good idea.  If you trust copperhead, I'd be fine with replacing `linux_hardened` with that. Having two of those seems redundant anyway.

Re. copperhead, my impression from lurking on their IRC is that the wiki doesn't tell the full story of where the project's at (my takeaway is that it kind of failed). The drama surrounding the project is why I thought it better to just focus on vanilla (KSPP existed before copperhead). Then again, I can't demonstrate that the vanilla mitigations actually help so all of it might turn out to be theathre ...
