From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miniupnpc_2: 2.1 -> 2.1.20190408, miniupnpd: 2.1 -> 2.1.20190502
Date: Mon, 13 May 2019 00:35:44 +0000
Message-ID: <61363.c491642671@nixpkgs.nixlore.dev>
In-Reply-To: <61363@nixpkgs.nixlore.dev>
References: <61363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61363#issuecomment-491642671
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now I noticed `miniupnpc` is actually pointing to `miniupnpc_1` which means unless explicitly pointing to version 2.x everything is using 1.x (which is really old). After doing a quick search it seems many packages are using version 1.x so dropping the 1.x series is beyond the scope of this PR.

I don't know the different between the 1.x series and 2.x series. I assume a project rewrite or some such? It probably makes sense to eventually drop the 1.x series... if anyone is up to the task of ensuring everything still works on the 2.x series.
