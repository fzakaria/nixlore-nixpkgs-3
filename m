From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Fri, 16 Aug 2019 23:25:41 +0000
Message-ID: <66730.c522180070@nixpkgs.nixlore.dev>
In-Reply-To: <66730@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#issuecomment-522180070
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you could squash all the commits, then the diff LGTM
```
git reset HEAD~3
git commit --amend --no-edit
git push <fork> <branch> --force
```
