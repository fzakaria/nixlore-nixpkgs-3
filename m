From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.localthings: 0.41.0 -> 0.42.0
Date: Mon, 28 Dec 2026 10:11:17 +0000
Message-ID: <604878.c8146838748@nixpkgs.nixlore.dev>
In-Reply-To: <604878@nixpkgs.nixlore.dev>
References: <604878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604878#issuecomment-8146838748
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-604878-to-release-26.11 origin/release-26.11
cd .worktree/backport-604878-to-release-26.11
git switch --create backport-604878-to-release-26.11
git cherry-pick -x 8af84b815ec2110e94d1462c6fff72a67a9839bf 1d83b769d9be88fcffc3f062f5c0c144c399b408
```
