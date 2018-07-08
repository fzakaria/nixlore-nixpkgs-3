From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Haskell bash completion
Date: Sun, 08 Jul 2018 00:20:06 +0000
Message-ID: <42657.r135218482@nixpkgs.nixlore.dev>
In-Reply-To: <42657@nixpkgs.nixlore.dev>
References: <42657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42657#pullrequestreview-135218482
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool stuff!

What do you think of making this a standard procedure for all packages? So, adding `optparse-applicative` to the dependencies should automatically set up a postInstall hook that tries to run `--bash-completion-script` on all binaries, install the result on success, or fail silently (in case it's not supported).

Pinging some Haskell people @peti @shlevy @domenkozar @Profpatsch
