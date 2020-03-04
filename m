From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Solr trys to create own log-folder in the store
Date: Wed, 04 Mar 2020 21:06:53 +0000
Message-ID: <81732.c594842068@nixpkgs.nixlore.dev>
In-Reply-To: <81732@nixpkgs.nixlore.dev>
References: <81732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81732#issuecomment-594842068
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally my thought would be to manage this via `systemd` but yeah this is a bug that should be remedied likely by wrapping the exposed `solr` binary with these environment variables.

Thanks for reporting this and consider me on it :+1:
