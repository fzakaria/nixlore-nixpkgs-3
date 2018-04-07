From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taffybar 1.0.0 broken in master
Date: Sat, 07 Apr 2018 01:07:43 +0000
Message-ID: <38531.c379421409@nixpkgs.nixlore.dev>
In-Reply-To: <38531@nixpkgs.nixlore.dev>
References: <38531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38531#issuecomment-379421409
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem. As a starting point, I have updated the [branch](https://github.com/averelld/nixpkgs/commits/taffybar-fixes) with the above suggestions, thanks @jtojnar , that is easier, and good to know.

Regarding legibility, apparently they use css now instead of the old rc, so maybe try putting [this default](https://github.com/travitch/taffybar/blob/master/taffybar.css) in your `~/.config/taffybar/` and adjusting the font(size).
