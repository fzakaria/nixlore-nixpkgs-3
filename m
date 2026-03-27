From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations and rollback to any configuration
Date: Fri, 27 Mar 2026 08:35:26 +0000
Message-ID: <24374.c4141006821@nixpkgs.nixlore.dev>
In-Reply-To: <24374@nixpkgs.nixlore.dev>
References: <24374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24374#issuecomment-4141006821
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there!
Author of the closed https://github.com/NixOS/nixpkgs/pull/105910 here. That PR was changing the legacy nixos-rebuild bash script and not the new "ng" Python one. I tried to implement it over there, but didn't make any progress. Since the old MR was not merged for >5 years and (because of initially me intertwining two features) there were lots of comments on it which I think put an even bigger burden on possible reviewers. So also from this perspective I think it would be better to start from a clean slate. I don't feel that comfortable with the ng script, so hopefully someone else can pick this up. The actual change should be rather trivial. Feel free to take inspiration (and/or content like the documentation) for the new MR.

I thought about closing the MR for a long time, but GitHubs "interesting" ideas about scraping interaction data (https://github.com/orgs/community/discussions/188488?sort=top) gave me the last push to move a lot of repositories to my personal git forge. Deleting them on GH closed a bunch of MRs including this one.
