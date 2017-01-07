From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: corrected implementation of services.exim.config
Date: Sat, 07 Jan 2017 14:09:25 +0000
Message-ID: <21727.c271085875@nixpkgs.nixlore.dev>
In-Reply-To: <21727@nixpkgs.nixlore.dev>
References: <21727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21727#issuecomment-271085875
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz, .config is unfortunately used inconsistently throughout the repo.

I quick (unscientific) browse through the docs shows it used as a filename, application configuration literal contents, NixOS modules, expressions... and so on.

Guess I'm used to seeing extraConf for literals and .config for files or expressions.

Maybe a series of docpatches for docs which are not explicit would be useful.

Thanks for looking at the PR, enjoy your day.
