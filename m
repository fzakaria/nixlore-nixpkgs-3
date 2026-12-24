From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_11: 11.27.0 -> 11.29.1
Date: Thu, 24 Dec 2026 14:22:20 +0000
Message-ID: <604673.c8036035635@nixpkgs.nixlore.dev>
In-Reply-To: <604673@nixpkgs.nixlore.dev>
References: <604673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604673#issuecomment-8036035635
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-604673-to-release-26.11 origin/release-26.11
cd .worktree/backport-604673-to-release-26.11
git switch --create backport-604673-to-release-26.11
git cherry-pick -x b41a6133c731ba44d5a769d3900b039f800bd382 d445ceb9c375f8cfa4b5060d475a70cb04d99c66 0bf1438061e134f6d8574b8fbe6c52660eb9615b 92606a2269c6255d261d8cbedb1a41a1fec2cbb9 d33229ebfde8ba67a91cf73e5b6a9410104c17a3 fd45f35b435d84b49ca3bb7ed5233bb99cec8b34 0af733c2b9462cb909def6b9f03e6924a79d2c02
```
