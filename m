From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Thu, 16 Apr 2020 19:14:50 +0000
Message-ID: <83474.c614844730@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-614844730
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy contrary to your reasoning I prefer we just put this on the back burner until the `acme` module goes through the cleanup we had suggested. I would prefer the `acme` to not have any changes until `20.03` is out and goes through a small stabilization period. If you have some serious pressing need to get this in `master` we should discuss that, but the `acme` module has enough "going on" with respect to the release which is likely coming in the next few days.

I'll mention I carefully chose the word "prefer" over "insist" above. Please don't feel I'm insisting. I'm just stating my opinion, and hopefully a reasonable explanation of why.

Your idea about a maintainers team is a fantastic idea and I fully support that.
