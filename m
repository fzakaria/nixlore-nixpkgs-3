From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Thu, 02 Apr 2020 21:38:04 +0000
Message-ID: <82461.c608103847@nixpkgs.nixlore.dev>
In-Reply-To: <82461@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#issuecomment-608103847
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks are working nicely now that https://github.com/NixOS/ofborg/pull/438 is merged :D. See https://gist.github.com/GrahamcOfBorg/c999ed1b03e7061cdd4f213cac6e394d for how such failures look. I'll now update the PR to fix those two instances of people not setting `githubId`s. Once merged, we'll probably have to fix those a bunch more times in the near future as old PRs get merged.
