From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql service: change default data directory for 17.09
Date: Sat, 20 May 2017 13:43:27 +0000
Message-ID: <25931.c302874044@nixpkgs.nixlore.dev>
In-Reply-To: <25931@nixpkgs.nixlore.dev>
References: <25931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25931#issuecomment-302874044
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I will change the PR to `/var/lib/mysql`.

What I'm also thinking about is if it would make sense to cleanup all the databases for the 17.09 release.
So that we have `/var/lib/postgres`, `/var/lib/mondo` etc.
