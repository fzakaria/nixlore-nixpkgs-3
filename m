From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] selinuxPackages: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 03:35:17 +0000
Message-ID: <606748.c8019255549@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748#issuecomment-8019255549
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-606748-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-606748-to-staging-26.11
git switch --create backport-606748-to-staging-26.11
git cherry-pick -x 9cedd5507666babc93c6875d16b72c61375b53c6 298350728078610e2088899f85c3e22920270d75 fed7752f873ca6cdf90e6394b519ef708557b64c e64b8f1d032f0e4c140aa24d45c900a65088112a 0f2271fc925f8a4f924f8d9cabcce682212e5723 cf5b0a1440aeb8c0c3a32cb663d88d89ffe53e6b d2cae9fdfc74b2d3deb846b4ba9c79829e4247c7 39d7f1a3ce7035f31cc2ffda9dd214ccfba3ff9c b40f79b5fe28cedd8ec275fec6c8d1f49a8f82b8 5b429dd480019cd413b59043a78a43f658248e5a 5a0944331d60148c318983b6ac57e655bbc2dec6 f17900f8dba9cafb6c25eb7b7b189ace71da972d d69343328bd89c6c7d5daa870063106f4a777d1b
```
