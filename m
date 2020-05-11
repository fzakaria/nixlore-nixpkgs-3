From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.testfixtures: 6.10.3 -> 6.14.1
Date: Mon, 11 May 2020 18:26:54 +0000
Message-ID: <87441.r409421814@nixpkgs.nixlore.dev>
In-Reply-To: <87441@nixpkgs.nixlore.dev>
References: <87441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87441#pullrequestreview-409421814
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/87441
2 packages failed to build:
python27Packages.connexion python37Packages.connexion

17 packages built:
gitAndTools.bump2version python27Packages.praw python27Packages.prawcore python27Packages.sopel python27Packages.testfixtures python37Packages.django-simple-captcha python37Packages.praw python37Packages.prawcore python37Packages.scrapy python37Packages.sopel python37Packages.testfixtures python38Packages.django-simple-captcha python38Packages.praw python38Packages.prawcore python38Packages.scrapy python38Packages.sopel python38Packages.testfixtures
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
