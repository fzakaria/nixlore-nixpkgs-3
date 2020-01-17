From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Fri, 17 Jan 2020 21:51:11 +0000
Message-ID: <77837.r344860984@nixpkgs.nixlore.dev>
In-Reply-To: <77837@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837#pullrequestreview-344860984
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the `add antoinerg as maintainer of python3Packages.dash-* ` commit, do you mind just doing:
```
  antoinerg = {
    email = "roygobeil.antoine@gmail.com";
    github = "antoinerg";
    githubId = 301546;
    name = "Antoine Roy-Gobeil";
  };
```
as `maintainers: add antoinerg`

then adding yourself to the other packages can remain as another commit.

Generally maintainer additions are separate from package changes.

Not sure how strong your git-fu is, let me know if you need help with altering git history. (but i would look at how to use `git rebase -i` if you're not already familiar)
