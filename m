From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebayes: 2017-08-23 -> 1.3.1 (2019-06-03)
Date: Mon, 18 Nov 2019 20:36:02 +0000
Message-ID: <73340.c555197807@nixpkgs.nixlore.dev>
In-Reply-To: <73340@nixpkgs.nixlore.dev>
References: <73340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73340#issuecomment-555197807
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind squishing the change into the last commit?
```
git reset HEAD^
git add pkgs/
git commit --amend --no-edit
git push <fork> <branch> --force
```
