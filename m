From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp-bin: drop
Date: Wed, 16 Dec 2026 14:09:00 +0000
Message-ID: <594421.c7773475385@nixpkgs.nixlore.dev>
In-Reply-To: <594421@nixpkgs.nixlore.dev>
References: <594421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594421#issuecomment-7773475385
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Would it be an option if I become the maintainer of floorp?

We have the requirement that for any browser a [committer](https://github.com/NixOS/nixpkgs-committers/) is needed:

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one committer among the maintainers, who actively reviews, merges and backports updates. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

Source: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

So you either you would have to be one yourself or find one to do it together with you.

(In all honesty, i suspect both of those options will be difficult to achieve in the short term :see_no_evil:)

What you can however definitely do is maintain it in some external repo.
