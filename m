From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] flashtool: 0.9.14.0 -> 0.9.22.3
Date: Sat, 02 Jul 2016 11:42:41 +0000
Message-ID: <16662.c230097793@nixpkgs.nixlore.dev>
In-Reply-To: <16662@nixpkgs.nixlore.dev>
References: <16662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16662#issuecomment-230097793
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end I have stopped trying and built an FHS environment instead. That said, I don't remember what exact problems did I have. I think that your first point could be solved by pre-`cd`ing into the directory using `makeWrapper`.

I can try running it with my phone (Xperia Z1 Compact) later and see what happens.
