From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Wed, 19 Sep 2018 11:25:15 +0000
Message-ID: <46779.c422764601@nixpkgs.nixlore.dev>
In-Reply-To: <46779@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422764601
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short update regarding the french support: we use dictionaries distributed by dicollecte.org. It provides multiple variants of french, namely `classique`, `moderne`, `reforme1990` and `any` (no edge-cases from the former listed variants from my understanding, unfortunately the descriptions are written in french).

All of them can fit as `fr_FR` from my understanding, but I'm not sure which one's the best solution as I don't speak french.

However this seems to be an issue with our `hunspell` packaging which is out of scope. I'd propose to remove french from the list of default languages (for now) and get this merged. From my experience most technical people use English as default language either, so this should be good-enough as **temporary** solution. Let's report the issue and see what french people think about this after that.

@jtojnar anything to add from your side?
