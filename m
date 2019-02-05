From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Tue, 05 Feb 2019 04:02:02 +0000
Message-ID: <45412.c460505190@nixpkgs.nixlore.dev>
In-Reply-To: <45412@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#issuecomment-460505190
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR completely replaces the file in question, so you could do `git checkout pkgs/games/minecraft-server/default.nix -- origin/master` (if this is the correct syntax) when merging to ignore changes on staging.

I'm on mobile so I hope I see the correct commits in the GitHub interface and don't confuse you. :p
