From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdmonitor service in 19.09 is misconfigured and fails to start
Date: Fri, 21 May 2021 00:31:53 +0000
Message-ID: <72394.c845569657@nixpkgs.nixlore.dev>
In-Reply-To: <72394@nixpkgs.nixlore.dev>
References: <72394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72394#issuecomment-845569657
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, my stance on the linked PR is that it'll require quite some time to review (I personally will come to it _someday_ hopefully in the next few months, though I definitely hope someone else will review it before). But, more importantly, that it is a much more major PR than should happen just a few days before the release; as mdadm is one of the most central pieces of a system that relies on it, and the problem at hand is overall something that people should be able to live with for one more release.

This being said, it's awesome that you made the PR to fix this, and I hope we can review and land it soon after the release! (FWIW, I'd suggest you undraft the PR, as I know I usually don't review draft PRs and I'd guess other people often do the same — if you followed the suggestions here I think the core idea should probably be OK already, especially with aanderse's review comments handled :))
