From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.testfixtures: 6.2.0 -> 6.3.0
Date: Mon, 03 Dec 2018 10:32:34 +0000
Message-ID: <51430.r180699377@nixpkgs.nixlore.dev>
In-Reply-To: <51430@nixpkgs.nixlore.dev>
References: <51430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51430#pullrequestreview-180699377
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built all proper dependents locally with success using `nix-review`.
The only caveat  was `python37Packages.scrapy` which doesn't support python37.
