From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nix-repl: Remove"
Date: Wed, 15 Aug 2018 14:48:07 +0000
Message-ID: <44903.c413221308@nixpkgs.nixlore.dev>
In-Reply-To: <44903@nixpkgs.nixlore.dev>
References: <44903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44903#issuecomment-413221308
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of nixpkgs packages are not maintained either and they too don't get removed in order to not breaks peoples workflows and configs. I don't see why nix-repl would be an exception to that.

Also see PR description for another reason not to remove it.
