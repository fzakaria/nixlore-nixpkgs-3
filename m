From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove Unstable Rust Packaging?
Date: Sun, 12 Jul 2015 19:12:26 +0000
Message-ID: <8697.c120754923@nixpkgs.nixlore.dev>
In-Reply-To: <8697@nixpkgs.nixlore.dev>
References: <8697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8697#issuecomment-120754923
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, you have a script that builds from source instead of downloading a binary. This still has to be updated every day to maintain freshness. Given that there's at least a week before the unstable branch updates (and lately it's been more like a month), and the fact that stable releases of nixpkgs are once every couple months, is there a place for daily changing packages in nixpkgs? Is there a reason it has to be in nixpkgs and not as part of some other nix repo?

But this issue is closed by nature of @wizeman being willing to maintain the nightly packages. My questions are more questions of policy. As such, I'm closing this issue.
