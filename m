From: "YordiLorenzo" <YordiLorenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hbkit: init at 0.5.4
Date: Mon, 24 Aug 2026 14:07:40 +0000
Message-ID: <550225.c5396376052@nixpkgs.nixlore.dev>
In-Reply-To: <550225@nixpkgs.nixlore.dev>
References: <550225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225#issuecomment-5396376052
X-GitHub-Login: YordiLorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260824140740.6JYj2QLBJkie6ftGI6T1SGHdR3GZ_yJ-0GCT5GSsw7E@z>

Both done, thanks.

Source now comes from the GitHub tag via `fetchFromGitHub` instead of `fetchPypi`. Rebuilt and the test suite still runs in `pytestCheckPhase`, plus the binary works.

Commit messages now carry `Assisted-by: Claude Code (claude-opus-5)` on both commits. Apologies for using the wrong disclosure form the first time round, I put it in a PR comment rather than a trailer.

Force pushed since it was a message rewrite on the existing two commits rather than new work.
