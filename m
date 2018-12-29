From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: 7.3 -> 7.4
Date: Sat, 29 Dec 2018 21:38:12 +0000
Message-ID: <51633.c450521813@nixpkgs.nixlore.dev>
In-Reply-To: <51633@nixpkgs.nixlore.dev>
References: <51633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51633#issuecomment-450521813
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any updates? I merged this with a staging commit ([ee77dd6](https://github.com/NixOS/nixpkgs/commit/ee77dd61e3b0ee561ff6ca4654894f8bced65d28)) and llvm+clang 7 built fine for me (x86_64 NixOS).

Interesting! I tried this myself, and it worked for me as well (rebased onto recent staging, same idea).

Let's revisit this, will update with rebased version in a few-- first for sake of sanity and curiosity investigating the issue a bit :).
