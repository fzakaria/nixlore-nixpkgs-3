From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Tue, 18 Sep 2018 11:38:09 +0000
Message-ID: <46779.c422359359@nixpkgs.nixlore.dev>
In-Reply-To: <46779@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422359359
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not really like that so many languages are enabled by default and modifying the list requires rebuilding. Ideally, the program should check [`DICPATH`](https://github.com/hunspell/hunspell/blob/master/docs/hunspell.1.md) and `XDG_DATA_DIRS` environment variables at runtime. Could you open an issue or PR upstream?
