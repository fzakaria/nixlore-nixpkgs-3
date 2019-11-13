From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deb: init at 1.21.1
Date: Wed, 13 Nov 2019 08:21:54 +0000
Message-ID: <73230.c553291473@nixpkgs.nixlore.dev>
In-Reply-To: <73230@nixpkgs.nixlore.dev>
References: <73230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73230#issuecomment-553291473
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you squash the commits?
```
git reset HEAD^
git add pkgs/
git commit --amend --no-edit
git push --force <fork> <branch>
```
