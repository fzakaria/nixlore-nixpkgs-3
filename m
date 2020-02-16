From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Sun, 16 Feb 2020 23:14:33 +0000
Message-ID: <79877.c586766416@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-586766416
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra As explained above already, this either has the disadvantage of: Losing error context if using https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-584978908 or significant complexity in Nix builtins using https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-584949864. If you know of a way to get an error message without losing context and without too much complexity, let me know, because I don't see it.

And as such, I still think this PR is the best way to implement this.
