From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, disable parallel builds on that arch.
Date: Thu, 09 Aug 2018 20:32:31 +0000
Message-ID: <44482.c411887537@nixpkgs.nixlore.dev>
In-Reply-To: <44482@nixpkgs.nixlore.dev>
References: <44482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44482#issuecomment-411887537
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, one advantage of the fix is that it will only consume 1 build core, so it shouldn't too adversely impact other aarch64 jobs.

I mean that will make the problem worse. We build everything so we have to wait for those 1 core jobs to finish for a release. But it may be worth doing anyway just because it is such a pain to build GHC.
