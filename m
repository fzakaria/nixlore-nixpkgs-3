From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.31.1 -> 0.32.1
Date: Mon, 20 Jan 2020 09:34:11 +0000
Message-ID: <75545.c576187464@nixpkgs.nixlore.dev>
In-Reply-To: <75545@nixpkgs.nixlore.dev>
References: <75545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75545#issuecomment-576187464
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, sorry about that - I was still playing around with work on those specs.

I've now added patches to either:
- resolve tests where a fix is known and merged (crystal-lang/crystal#8640), or
- mark them as pending where its a known issue (crystal-lang/crystal#8699, crystal-lang/crystal#8629).

This lets the check phase run for some added sanity / confirmation that the build is stable.
