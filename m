From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Tue, 22 Dec 2026 05:44:39 +0000
Message-ID: <601905.c7938748031@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#issuecomment-7938748031
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-601905-to-release-26.11 origin/release-26.11
cd .worktree/backport-601905-to-release-26.11
git switch --create backport-601905-to-release-26.11
git cherry-pick -x 633fa888c48457ea6f6299d73f79a83440b116f0 449321d7f3f9d10c9c57c962374d416708f769e0 40e758659ab4196f443dfb759ec24829d6852c7a d52287952cefc8e55ce7a87443bd2443a944f54e 4deebed3b277010f81a1fa24e81c7e82d26e1f11 6deb829e00622633aa0f41a5aaf945b6f0d778ad eb70049ef97fdce9790b6493effbfe80393e6e22 619dc093db82a9742d1845e843953266928dd851 78432c2b8309a4c5bec5977461efa2a6f433d02a 7f5f77819b1fb969e41326ddb44cfdc9113b3382 d52a3722bb2d628fb51e117f0f261743d243e930
```
