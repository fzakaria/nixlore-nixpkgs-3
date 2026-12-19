From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cryptomator: 1.19.7 -> 1.20.0
Date: Sat, 19 Dec 2026 17:10:41 +0000
Message-ID: <604701.c7871221112@nixpkgs.nixlore.dev>
In-Reply-To: <604701@nixpkgs.nixlore.dev>
References: <604701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604701#issuecomment-7871221112
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-604701-to-release-26.05 origin/release-26.05
cd .worktree/backport-604701-to-release-26.05
git switch --create backport-604701-to-release-26.05
git cherry-pick -x 18b867b7c877a0f073d3c7b958d5cb00519e59b2 ed538ae6c733eadaeef0fb6dfb1ff9f9cf571677 df2d80c95ea79a0090ae2f6d93aa7a4792c44e87 4f3fcc52a3cb93910a8d7a091aaf9eb4dae0e74e 596a1f47e6145efdbf28b463f62a7c2b2f1c9444 f303f57bc657b7744ced62f837b48e0f46049cfa 26da9ebf7ff4b2485f94a3470ecbfb59dbf965e1 a54bb00d0a62e9e21a8f4877951ec169dce8211d e407cecfba117b94ab501c93bb35d988b361cc0d 7ba1749d3aa165d5a8eb1952480458dd9a900e58 f7fcbe4a8edd210453d094ff097bc25534eb26b2
```
