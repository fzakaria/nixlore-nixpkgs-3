From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rustcBeta: Fix build
Date: Tue, 09 Aug 2016 05:15:10 +0000
Message-ID: <17316.c238455709@nixpkgs.nixlore.dev>
In-Reply-To: <17316@nixpkgs.nixlore.dev>
References: <17316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17316#issuecomment-238455709
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok! These latest changes (before the rebase against master) finally contain a workaround for that dreadful segmentation fault on Darwin.

I wasn't able to track down the issue completely yet, and the workaround isn't the nicest, but at least it's working fine.

Can you all please test on NixOS and Darwin? I tested `rustStable` and `rustBeta` on NixOS and `rustStable` on Darwin. `rustUnstable` is building on my machine right now.
