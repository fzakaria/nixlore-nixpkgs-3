From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi 18.5 -> 18.6
Date: Wed, 18 Mar 2020 19:24:31 +0000
Message-ID: <82317.c600816178@nixpkgs.nixlore.dev>
In-Reply-To: <82317@nixpkgs.nixlore.dev>
References: <82317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82317#issuecomment-600816178
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> still had trouble with squashing so I redid the commit on fresh... I guess this will help me in the future: https://www.internalpointers.com/post/squash-commits-into-one-git

if you don't care about commit messages:
```
git reset HEAD^
git add pkgs/
git commit --amend --no-edit
```
if you do care:
```
git rebase -i HEAD~N
```
