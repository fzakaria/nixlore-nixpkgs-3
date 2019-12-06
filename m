From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: angr
Date: Fri, 06 Dec 2019 00:24:10 +0000
Message-ID: <67413.c562378043@nixpkgs.nixlore.dev>
In-Reply-To: <67413@nixpkgs.nixlore.dev>
References: <67413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67413#issuecomment-562378043
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have started [angr/nixpkgs](https://github.com/angr/nixpkgs)!

As per the discussion above, it seems more pertinent to isolate the "home-developed" `angr` related packages into a dedicated repository, made available on NUR.

Packages for which I had a PR waiting in NixOS/nixpkgs, are already migrated.
Expressions for other `angr` components will follow.

As my development environment is a bit messy right now (using my fork, the normal nixpkgs, plus the new NUR repo in local), I will wait to have tidied a bit before sharing my nix expressions as examples in [angr/nixpkgs](https://github.com/angr/nixpkgs).

Feel free to reach out if you have questions :)
Or to contribute by opening issues and submitting PRs!
