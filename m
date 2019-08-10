From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: 1.6.5 -> 1.7.0
Date: Sat, 10 Aug 2019 12:54:05 +0000
Message-ID: <59440.c520146760@nixpkgs.nixlore.dev>
In-Reply-To: <59440@nixpkgs.nixlore.dev>
References: <59440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59440#issuecomment-520146760
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a `19.03` server I maintain which utilizes `apr` for some custom code I used overlays to replace `apr` with `1.7.0` as provided by the bot. After poking around a bit everything was functioning as expected :+1:

Looks like newer `subversion` packages are available, so we can update to them and then rebase this. After that time to run `nix-review pr 59440` I guess.
