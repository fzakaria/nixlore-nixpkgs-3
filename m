From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.txtorcon: 18.0.2 -> 18.3.0
Date: Wed, 24 Oct 2018 11:39:49 +0000
Message-ID: <47670.c432621530@nixpkgs.nixlore.dev>
In-Reply-To: <47670@nixpkgs.nixlore.dev>
References: <47670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47670#issuecomment-432621530
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side comment here: you can find the latest worklogs of this bot [here](https://github.com/ryantm/nixpkgs-update/issues/62). 
There is plenty of packages that it fails to update automatically so PRs for these are welcome.

Also: leaving comments on bot's PR when you notice "things" can help the review process. Plenty of scenarios would need humans double-checking:
* a build input is not needed anymore
* or the new version provides new features but it needs some configure flags or some new build inputs
* patches that should not be applied anymore because it was fixed upstream
* etc...
