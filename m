From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rake: associated Gem is not exposed
Date: Mon, 07 Dec 2026 11:07:26 +0000
Message-ID: <78900.c7480064833@nixpkgs.nixlore.dev>
In-Reply-To: <78900@nixpkgs.nixlore.dev>
References: <78900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78900#issuecomment-7480064833
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As answered above, the `rake` package only provides the executable; use `ruby.withPackages (p: [ p.rake ])` or `bundlerEnv` to get the gem.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
