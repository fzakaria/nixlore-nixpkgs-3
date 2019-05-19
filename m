From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Sun, 19 May 2019 10:48:59 +0000
Message-ID: <44343.c493746455@nixpkgs.nixlore.dev>
In-Reply-To: <44343@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#issuecomment-493746455
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin I think you're having trouble finding 1 person willing to merge each of these changes. Some of these changes individually aren't a big deal to merge, but all together at the same time make it difficult to be certain regressions aren't introduced. If this was broken into several PRs I'm guessing at least a few of the new PRs would be merged much sooner than this individual PR would be. Merging the contents of this PR spread out over several PRs over a period of time would likely also help tracking down any potential regressions that might arise from this much quicker.

Just my 2 cents.
