From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add writeTextDir (forgotten commit for merged nixos modules)
Date: Sun, 23 Mar 2014 16:15:01 +0000
Message-ID: <2006.c38387064@nixpkgs.nixlore.dev>
In-Reply-To: <2006@nixpkgs.nixlore.dev>
References: <2006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2006#issuecomment-38387064
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what i was trying to convince on irc and with pull request a while ago, but abandoned the idea, because everyone said to just use buildEnv, and i think solution with buildEnv and writeTextDir is currently good enough(i eventually like it compared to other alternatives).
It would be good to merge this, beause we have a few failing modules, but we should also open an issue request to generalize all those derivations doing the same thing, symlinking files, on more or less ugly way.
