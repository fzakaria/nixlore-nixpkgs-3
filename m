From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Add support for the REQUIRE_SIGNIN_VIEW option
Date: Fri, 15 Mar 2019 10:23:26 +0000
Message-ID: <57671.c473233588@nixpkgs.nixlore.dev>
In-Reply-To: <57671@nixpkgs.nixlore.dev>
References: <57671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57671#issuecomment-473233588
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I'm just wondering what your opinion on option overload is since you've run benchmarks?

Maintaining backwards compatibility is key, but the amount of dislocated documentation this module is gaining is getting unwieldy... and part of the motivation for this PR is simply because an option wasn't documented in NixOS. IMHO this module is perfect candidate for porting the config option to an attrSet (in a backwards compatible way, at least for a few releases) and making it clear that documentation is maintained upstream.

Thoughts?
