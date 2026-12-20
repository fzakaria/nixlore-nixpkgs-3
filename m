From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/review: minimize comments when backport commit check is dismissed
Date: Sun, 20 Dec 2026 14:43:02 +0000
Message-ID: <584128.c7888670614@nixpkgs.nixlore.dev>
In-Reply-To: <584128@nixpkgs.nixlore.dev>
References: <584128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584128#issuecomment-7888670614
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth noting that unlike other ci-posted blocking reviews, the _'cherry-pick differs from original'_ review also includes the actual diff vs the original. Therefore, even after one committer has checked and dismissed, it may still be useful to keep that diff visible to make other reviewers' lives easier.
