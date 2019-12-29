From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qjoypad: 4.1.0 -> 4.3.0
Date: Sun, 29 Dec 2019 21:01:15 +0000
Message-ID: <74330.r336974915@nixpkgs.nixlore.dev>
In-Reply-To: <74330@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330#pullrequestreview-336974915
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash all the commits to adhere to contributing.md
```
git reset HEAD~4
git add pkgs/
git commit --amend --no-edit
git push <fork> <branch> --force
```
