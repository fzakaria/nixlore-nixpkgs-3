From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qjoypad: 4.1.0 -> 4.3.0
Date: Mon, 23 Dec 2019 20:23:59 +0000
Message-ID: <74330.c568573224@nixpkgs.nixlore.dev>
In-Reply-To: <74330@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330#issuecomment-568573224
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dont forget to squash the commits
```
git reset HEAD~8
git add pkgs/
git commit --amend --no-edit
git push <fork> <branch> --force
```
