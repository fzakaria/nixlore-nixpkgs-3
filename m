From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: build with gmime2 for now
Date: Thu, 19 Apr 2018 16:35:24 +0000
Message-ID: <39146.c382800748@nixpkgs.nixlore.dev>
In-Reply-To: <39146@nixpkgs.nixlore.dev>
References: <39146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39146#issuecomment-382800748
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. Hm. I don't think it's likely that things will really break if some tests fail with small output differences.

We could also just keep the previous version of gmime3 just for notmuch. (Which is the best solution, IMHO.)
