From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium meta error broke the bot testing pipeline
Date: Thu, 26 Apr 2018 22:27:06 +0000
Message-ID: <39575.c384808010@nixpkgs.nixlore.dev>
In-Reply-To: <39575@nixpkgs.nixlore.dev>
References: <39575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39575#issuecomment-384808010
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anton-Latukha if you want to prevent other people from getting hit by such things, in two hours you probably could look at the ofborg README, look at the instructions to run the meta-check locally, find out how to actually do this with minimal changes (right now this doesn't seem to work as-is), and PR a documentation (and maybe `outpaths.nix` patch) against ofborg. Or maybe port meta checks to `maintainers/scripts/test-eval-release.sh` in nixpkgs…
