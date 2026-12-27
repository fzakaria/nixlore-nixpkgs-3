From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubioath-flutter: 7.5.0 -> 7.5.2
Date: Sun, 27 Dec 2026 18:42:30 +0000
Message-ID: <605337.c8127697352@nixpkgs.nixlore.dev>
In-Reply-To: <605337@nixpkgs.nixlore.dev>
References: <605337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605337#issuecomment-8127697352
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605337-to-release-26.11 origin/release-26.11
cd .worktree/backport-605337-to-release-26.11
git switch --create backport-605337-to-release-26.11
git cherry-pick -x eccaf3201a25962583c43703dfa2968bec0fcd26
```
