From: "ninjarai4" <ninjarai4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Tue, 18 Sep 2018 22:59:44 +0000
Message-ID: <46779.c422586464@nixpkgs.nixlore.dev>
In-Reply-To: <46779@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422586464
X-GitHub-Login: ninjarai4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this on my machine again. Seems ok for en-us and it-it (I don't speak Italian so I can't say for sure), but I couldn't get fr-any to work. There is no fr-any option in typing-booster and both fr and fr_FR trigger a error "☹ fr dictionary not found. Please install hunspell dictionary!" or "☹ fr_FR dictionary not found. Please install hunspell dictionary!". Emoji names seem to work properly in any language though, I don't think it uses hunspell for those. Also it would type an odd character after selecting a word candidate unless I checked the box labeled "Use a workaround for a bug in QT im module", but I think that's not an issue we can solve here.
