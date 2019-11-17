From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polybar: 3.4.0 -> 3.4.1
Date: Sun, 17 Nov 2019 07:36:29 +0000
Message-ID: <73218.c554721046@nixpkgs.nixlore.dev>
In-Reply-To: <73218@nixpkgs.nixlore.dev>
References: <73218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73218#issuecomment-554721046
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind squashing this down to 2 commits?

```
git rebase -i HEAD~3
# move bottom line up one
# instead of pick on fix build commit, choose squash
# save
# then push
```
should be the bump, and add as maintainer.
Fixing the build should be included in the bump
