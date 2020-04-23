From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mit-scheme: 9.2 -> 10.1.10
Date: Thu, 23 Apr 2020 17:08:07 +0000
Message-ID: <85870.c618522711@nixpkgs.nixlore.dev>
In-Reply-To: <85870@nixpkgs.nixlore.dev>
References: <85870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85870#issuecomment-618522711
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please rebase your branch ontop of master, and force push to fix eval:
```
git pull -r origin/master
git push --force .. ..
```
