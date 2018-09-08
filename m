From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Sat, 08 Sep 2018 23:35:27 +0000
Message-ID: <38991.c419679962@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419679962
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, so I guess linking every derivation is out of the question. We could have an NixOS option that is on by default, which adds the compatibility environment variables. It's nasty, but breaking applications is also nasty I think.

We could also decide that this doesn't hit as many people and those people just need to upgrade their nix-env.
