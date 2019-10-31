From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentracing: init at 2.2.0
Date: Thu, 31 Oct 2019 05:38:33 +0000
Message-ID: <67760.c548224172@nixpkgs.nixlore.dev>
In-Reply-To: <67760@nixpkgs.nixlore.dev>
References: <67760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67760#issuecomment-548224172
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to fix the commit history, please do:

```
git rebase -i HEAD~3
# then delete the middle wrong commit, and switch the other two lines/commits
git pull -r origin master  # to rebase on top of current master
# resolve conflicts
git add .
git rebase --continue
```
