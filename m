From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Mon, 23 Apr 2018 07:04:59 +0000
Message-ID: <34066.c383475036@nixpkgs.nixlore.dev>
In-Reply-To: <34066@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#issuecomment-383475036
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got stalled by a bug in the existing `pypy` package when I tried to test @FRidh’s suggestion of `sitePackages = "lib/${libPrefix}/site-packages"`. I’ve split off that bug as #39356, and reverted the suggested change, as it seems to make things [worse](https://github.com/NixOS/nixpkgs/pull/34066#issuecomment-362987119).
