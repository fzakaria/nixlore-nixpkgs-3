From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: make owner and repo accessible
Date: Wed, 04 Jul 2018 01:35:37 +0000
Message-ID: <42771.c402337361@nixpkgs.nixlore.dev>
In-Reply-To: <42771@nixpkgs.nixlore.dev>
References: <42771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42771#issuecomment-402337361
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be possible to use `passthru.github = { inherit owner repo; }`. I don't know about you guys, but I try to avoid parsing string in Nix however I can!
