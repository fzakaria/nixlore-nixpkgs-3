From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Mon, 18 May 2020 01:26:17 +0000
Message-ID: <87853.c629897414@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-629897414
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing that popped into my mind is that if we start using GitHub Actions, we should carefully consider the [limits that are in place](https://help.github.com/en/actions/getting-started-with-github-actions/about-github-actions#usage-limits).

I'm not sure what I should do with this until the limits are addressed as there isn't much point in cleaning up the repo to comply with the `.editorconfig` unless it is going to be enforced.

Moving the check to `ofborg` would be an option to sidestep this but I'm not a rustacean so it's unlikely that I'll be implementing it anytime soon.
