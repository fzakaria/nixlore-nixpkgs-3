From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: add hiddenServices.<name>.authorizeClient
Date: Wed, 07 Feb 2018 18:17:34 +0000
Message-ID: <34690.c363860880@nixpkgs.nixlore.dev>
In-Reply-To: <34690@nixpkgs.nixlore.dev>
References: <34690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34690#issuecomment-363860880
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Should I maybe add `types.nonEmptyListOf` in `types.nix`?~
I implemented `types.nonEmptyListOf` and used it in the Tor module.
