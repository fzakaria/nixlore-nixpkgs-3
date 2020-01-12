From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbvisualizer: 9.5.7 -> 10.0.25
Date: Sun, 12 Jan 2020 04:48:25 +0000
Message-ID: <76918.c573381911@nixpkgs.nixlore.dev>
In-Reply-To: <76918@nixpkgs.nixlore.dev>
References: <76918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76918#issuecomment-573381911
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly LGTM, remember to adhere to [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) by squashing the small change commits
```
git reset HEAD^ # put last commit into unstaged
git add pkgs/
git commit --amend --no-edit
git push <fork> <branch> --force
```
