From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (WIP) matrix-synapse: 0.31.2 -> 0.33.0
Date: Mon, 20 Aug 2018 13:51:23 +0000
Message-ID: <43889.c414323407@nixpkgs.nixlore.dev>
In-Reply-To: <43889@nixpkgs.nixlore.dev>
References: <43889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43889#issuecomment-414323407
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the original branch I had loops of tracebacks for `ValueError: Server name 'server_postgres' contains invalid characters` (and same for `server_sqlite`). I stopped the tests after ~30s, from the idea that this error was quite unlikely to be transient.

My internet connection has apparently decided it doesn't like me today so I can't just rebase on latest 18.03, but if it works now, great! This PR is unfortunately still blocked on defining what exactly should be backported, which should be decided in https://github.com/NixOS/rfcs/pull/29#issuecomment-409792131. I personally feel it should, but… :)
