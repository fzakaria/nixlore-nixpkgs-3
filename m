From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Thu, 18 Apr 2019 13:29:53 +0000
Message-ID: <21403.c484509078@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-484509078
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden: I think most of the dependencies should already be in nixpkgs, so only the most direct dependencies should be left after a rebase. Also, most of the patches should already be applied upstream.

The main hurdles I had previously, were with `blivet` itself and while the upstream project has a comprehensive test suite, they apparently didn't run it and tests were failing even on release versions on their side. However, this should have changed and they should now actually run the test suite on their side, which makes it easier for us to distinguish whether a test failure is our fault.

Sorry for not getting to that earlier, I'll try to do a rebase and check whether things got better before May the 5th 2019. If not I'll report back here.
