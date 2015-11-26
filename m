From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: reenable tests, allow override of configureFlags
Date: Thu, 26 Nov 2015 00:37:52 +0000
Message-ID: <11155.c159767062@nixpkgs.nixlore.dev>
In-Reply-To: <11155@nixpkgs.nixlore.dev>
References: <11155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11155#issuecomment-159767062
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of this PR, but one advantage of my approach to `fpath` is that it includes other profiles like `~/.nix-profile` so that packages installed with `nix-env` have completions too. I definitely forgot `pathsToLink`, I'll add that (I guess it works because my desktop environment links `/share`?). Let me know any feedback.
