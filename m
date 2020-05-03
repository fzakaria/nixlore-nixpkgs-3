From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: fix --with-upstream-urllib3
Date: Sun, 03 May 2020 19:44:50 +0000
Message-ID: <86668.c623169668@nixpkgs.nixlore.dev>
In-Reply-To: <86668@nixpkgs.nixlore.dev>
References: <86668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86668#issuecomment-623169668
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did check that the `packages` list is indeed pruned now, I tried replacing `'telegram.vendor.ptb_urllib3'` with `'telegram.vendor'`, but would still get installed and imported.
