From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github: clarify things done re: sandboxing
Date: Wed, 30 Oct 2019 17:29:51 +0000
Message-ID: <72201.c548023524@nixpkgs.nixlore.dev>
In-Reply-To: <72201@nixpkgs.nixlore.dev>
References: <72201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72201#issuecomment-548023524
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash into one commit
```
git reset HEAD~2
git add .github
git commit --amend --no-edit
git push <fork> <branch> --force
```
