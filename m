From: "y-usuzumi" <y-usuzumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for the desktop protocol is missing in KIO after upgrading to plasma desktop 5.17.5
Date: Mon, 10 Feb 2020 17:07:12 +0000
Message-ID: <79707.c584228008@nixpkgs.nixlore.dev>
In-Reply-To: <79707@nixpkgs.nixlore.dev>
References: <79707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79707#issuecomment-584228008
X-GitHub-Login: y-usuzumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ttuegel , yes, I noticed the regression right after I upgraded my system with`nix-channel --update` followed by `nix build --no-link -f '<nixpkgs/nixos>' config.system.build.toplevel` followed by `nixos-rebuild switch` (I have network issues and I found this workaround somewhere on GitHub).

Before the upgrade I was running plasma 5.16.5 where it worked well.

Might be stupid but how can I clear the cache of `ksycoca`? I tried things like `kbuildsycoca5  --noincremental` with no luck. I also tried with a new user but had the same issue.
