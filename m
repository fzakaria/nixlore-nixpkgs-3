From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grex: init at 1.0.0
Date: Fri, 24 Jan 2020 00:41:14 +0000
Message-ID: <76539.c577944254@nixpkgs.nixlore.dev>
In-Reply-To: <76539@nixpkgs.nixlore.dev>
References: <76539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76539#issuecomment-577944254
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash commits:

```
git reset HEAD^
git add pkgs/
git commit --amend --no-edit
git push .. .. --force
```
