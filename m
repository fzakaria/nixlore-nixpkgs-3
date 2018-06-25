From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-8.4.3: minor fixes for cross-musl, same as used with 8.2.2
Date: Mon, 25 Jun 2018 20:44:54 +0000
Message-ID: <42581.c400089376@nixpkgs.nixlore.dev>
In-Reply-To: <42581@nixpkgs.nixlore.dev>
References: <42581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42581#issuecomment-400089376
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And x86_64-linux-gnu -> aarch64-linux-musl ! \o/

I'll look into doing similar for HEAD--822 should already work (and have these changes), see #37598 (that originally made the changes in this PR to 8.4.2 but those were lost in update or something).

I didn't make the ncurses/etc change since it didn't seem necessary for the configurations I was testing this time 'round, presumably addressed upstream :).
