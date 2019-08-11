From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.1.4 -> 1.2.1
Date: Sun, 11 Aug 2019 23:06:10 +0000
Message-ID: <66375.c520268763@nixpkgs.nixlore.dev>
In-Reply-To: <66375@nixpkgs.nixlore.dev>
References: <66375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66375#issuecomment-520268763
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg checks didn't succeed, which breaks master evaluation (in addition to another cause), both are fixed with above PR. Reviewers should look at these checks before merging
