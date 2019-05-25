From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.bjoern: 2.2.3 -> 3.0.0
Date: Sat, 25 May 2019 12:51:04 +0000
Message-ID: <61887.c495916106@nixpkgs.nixlore.dev>
In-Reply-To: <61887@nixpkgs.nixlore.dev>
References: <61887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61887#issuecomment-495916106
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the darwin failure, I'm finding it a bit of a heisenbug. It failed for me in the same way as for @GrahamcOfBorg  the first time I tried, but when trying to investigate, I can't get it to fail again. It's a bit painful because the stderr is swallowed, leaving us with no explanation for the original failure.
