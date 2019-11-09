From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: drop module
Date: Sat, 09 Nov 2019 11:33:16 +0000
Message-ID: <72961.c552091544@nixpkgs.nixlore.dev>
In-Reply-To: <72961@nixpkgs.nixlore.dev>
References: <72961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72961#issuecomment-552091544
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aristaeus yeah the module isn't complete, makes far too many assumptions, and only works use under fairly limited scope.

I'd love to coordinate with you if you're rewriting this, as my motivation for this PR is changes I'm making to the `httpd` module. I'll ping you in my upcoming `httpd` PR.

Thank you!
