From: "blast-hardcheese" <blast-hardcheese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSP fails to build on Darwin 10.10
Date: Sun, 18 Jan 2015 22:54:52 +0000
Message-ID: <4689.c70430635@nixpkgs.nixlore.dev>
In-Reply-To: <4689@nixpkgs.nixlore.dev>
References: <4689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4689#issuecomment-70430635
X-GitHub-Login: blast-hardcheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, a workaround is to point your `NIX_PATH` at a clone of https://github.com/joelteon/nixpkgs

When I need to build something that needs OpenSP, I run:
`export NIX_PATH='nixpkgs=/Users/blast/Projects/nix/ynixpkgs'`, where ynixpkgs is an up-to-date clone of @joelteon's repo.
