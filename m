From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pygit2: 1.1.1 -> 1.2.1
Date: Mon, 11 May 2020 21:07:17 +0000
Message-ID: <87375.r409531467@nixpkgs.nixlore.dev>
In-Reply-To: <87375@nixpkgs.nixlore.dev>
References: <87375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87375#pullrequestreview-409531467
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/87375
3 packages failed to build:
gitAndTools.git-annex-metadata-gui python37Packages.git-annex-adapter python38Packages.git-annex-adapter

9 packages built:
gitfs gitless python37Packages.powerline python37Packages.pygit2 python38Packages.powerline python38Packages.pygit2 sourcehut.gitsrht sourcehut.listssrht sourcehut.mansrht
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
