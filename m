From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-call: 0.29.0 -> 0.30.2
Date: Mon, 21 Dec 2026 11:11:19 +0000
Message-ID: <605279.c7910124930@nixpkgs.nixlore.dev>
In-Reply-To: <605279@nixpkgs.nixlore.dev>
References: <605279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605279#issuecomment-7910124930
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605279-to-release-26.11 origin/release-26.11
cd .worktree/backport-605279-to-release-26.11
git switch --create backport-605279-to-release-26.11
git cherry-pick -x 0e670791b7a33f99963b4d0e9c2f6ec5ddd6bcbd
```
