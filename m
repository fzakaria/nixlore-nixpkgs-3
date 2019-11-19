From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-fast-syntax-highlighting:init at 1.54
Date: Tue, 19 Nov 2019 23:01:20 +0000
Message-ID: <65429.r319413270@nixpkgs.nixlore.dev>
In-Reply-To: <65429@nixpkgs.nixlore.dev>
References: <65429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65429#pullrequestreview-319413270
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash all commits:
```
git reset HEAD~6
git add pkgs/
git commit --amend --no-edit
git push --force <fork> <branch>
```
