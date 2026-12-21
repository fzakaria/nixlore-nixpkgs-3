From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [nixos-26.11] mitmproxy: 12.3.1 -> 12.3.2
Date: Mon, 21 Dec 2026 02:09:21 +0000
Message-ID: <604396.c7899304266@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396#issuecomment-7899304266
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-604396-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-604396-to-staging-26.05
git switch --create backport-604396-to-staging-26.05
git cherry-pick -x 626d003e78e803340965635185017ef8b61b18b6 c750eeb9d4ea645052d94bf0d88949c2cfbf90c9 86f00dcbbbad4fc5f1a3bdb641b4438f1c1c705d 5ab2d7bf3a939b2ab4a68d0c46181774b9bd0976 faf125e3bd29171a5130b1c9f98b3b80f7f557ac ba70eed82f010355a322eb000f48182494cb8456
```
