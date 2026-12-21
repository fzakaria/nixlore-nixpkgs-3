From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] t3code: 0.1.8 -> 0.1.17
Date: Mon, 21 Dec 2026 09:32:54 +0000
Message-ID: <589125.c7907752895@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125#issuecomment-7907752895
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-589125-to-release-26.11 origin/release-26.11
cd .worktree/backport-589125-to-release-26.11
git switch --create backport-589125-to-release-26.11
git cherry-pick -x d5f1aa0f27b4e295e118267b2b254bb60af5702c e83cc54d119aa2f5ce3ed4c62ad9f3b52c109bcd 21e961303b9af17fc816245542fcaa8c955476ee 62cf95a44ce61058cdb26bfe1791622a5ffffb85 dff3fa5c535be56f4b10a4adebfb47ffd53be382 1776d7986f6e59cee1223ea216d64e1b7c35a3fa 8c8dde088462caef9919d6aa7cbb4ff7395c211a
```
