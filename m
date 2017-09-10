From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-unicorn: include explicit dependency on python 2 during build
Date: Sun, 10 Sep 2017 13:58:03 +0000
Message-ID: <29200.c328344383@nixpkgs.nixlore.dev>
In-Reply-To: <29200@nixpkgs.nixlore.dev>
References: <29200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29200#issuecomment-328344383
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two points:

1. The understanding that informed my original commit was that unicorn actually works well with Python 3, but happens to need Python 2 during compilation only. However, the actually merged-in commit disables Python 3 altogether. Was this intentional?

2. ~~The PR was against 17.09, and the cherry-picked commit that actually made it into nixpkgs was against master. It is my understanding that the latter solution is actually more correct... but this still leaves the task of cherry-picking to 17.09 open~~ (Edit: incorrect; cherry-picking already happened)
