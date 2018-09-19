From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Wed, 19 Sep 2018 09:01:56 +0000
Message-ID: <46779.c422718297@nixpkgs.nixlore.dev>
In-Reply-To: <46779@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422718297
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  There is no fr-any option in typing-booster and both fr and fr_FR trigger a error "☹ fr dictionary not found. Please install hunspell dictionary!" or "☹ fr_FR dictionary not found. Please install hunspell dictionary!"

There's a difference between the attribute name and for `hunspellDicts` in `nixpkgs`and the actual filename in `share/hunspell`. Unfortunately I couldn't find a hunspell dict with `fr_FR` using `nix-locate`.

I'll try to add one and check french completion.
