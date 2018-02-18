From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: Add update script
Date: Sun, 18 Feb 2018 15:35:29 +0000
Message-ID: <35116.r97406812@nixpkgs.nixlore.dev>
In-Reply-To: <35116@nixpkgs.nixlore.dev>
References: <35116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35116#pullrequestreview-97406812
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure I’m liking this much. Are we soon going to have hundreds of individual custom setups like this?

If at least the update logic was separate from the derivation itself, but right now that is not the case.

Bumping up a nodejs version is a matter of changing only a few lines and adjusting the sha. I don’t think the extra logic this PR introduces is worth it TBH.
