From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tw-rs: init at 0.1.26
Date: Sat, 06 May 2017 07:20:48 +0000
Message-ID: <25514.c299621674@nixpkgs.nixlore.dev>
In-Reply-To: <25514@nixpkgs.nixlore.dev>
References: <25514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25514#issuecomment-299621674
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I squashed your commits into one. It would be helpful in the future to not use `git pull` in a pull request, as it creates a merge commit. Instead a `git pull --rebase` or `git fetch origin master` (if `origin` points to `nixos/nixpkgs`) followed by `git rebase origin/master` makes it easier for maintainers. Usually most contributors also create one branch per package, as it allows to create multiple pull requests at the time without interference.
