From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash: cannot open help files
Date: Fri, 10 Sep 2021 12:23:55 +0000
Message-ID: <60361.c916865041@nixpkgs.nixlore.dev>
In-Reply-To: <60361@nixpkgs.nixlore.dev>
References: <60361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60361#issuecomment-916865041
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built the documentation and put the documentation in the XDG_DATA_DIRS. I can browse the manual and the tutorial via `yelp` but running gnucash in debug mode says "Unsupported action" and according to strace the application doesn't try to open the documentation directories... and the same happens for evince (can see the documentation in yelp but the application won't display it), maybe it's the same issue
