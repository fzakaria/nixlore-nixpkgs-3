From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport staging-26.11] python3Packages.pydantic: CVE-2026-133276, CVE-2026-133421, CVE-2026-133422, CVE-2026-133424, CVE-2026-133428
Date: Tue, 22 Dec 2026 11:57:46 +0000
Message-ID: <598511.c7949912137@nixpkgs.nixlore.dev>
In-Reply-To: <598511@nixpkgs.nixlore.dev>
References: <598511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598511#issuecomment-7949912137
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat it was not (I should have blocked the PR, I guess). The just merged version upgrade had a number of breaking changes and a major Rust rewrite. *If* we consider stable policy, it's not backportable.

I personally think it should be reverted, but then we should merge this PR instead, and there's some more CVE work on top to follow up with then. (I was hoping we can clear the easy batch presented here now and check the few remaining issues later.)
