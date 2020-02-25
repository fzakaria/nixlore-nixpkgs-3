From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metastore: init at 1.1.2
Date: Tue, 25 Feb 2020 20:09:31 +0000
Message-ID: <80914.c591044938@nixpkgs.nixlore.dev>
In-Reply-To: <80914@nixpkgs.nixlore.dev>
References: <80914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80914#issuecomment-591044938
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assuming to just want the last 3 commits:

```
git rebase HEAD~3 --onto master
git push .. .. --force
```
