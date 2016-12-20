From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Acme dependency is not maintained.
Date: Tue, 20 Dec 2016 11:16:16 +0000
Message-ID: <21300.c268218292@nixpkgs.nixlore.dev>
In-Reply-To: <21300@nixpkgs.nixlore.dev>
References: <21300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21300#issuecomment-268218292
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See [this mailing list message](http://lists.science.uu.nl/pipermail/nix-dev/2016-December/022348.html). tl;dr: it is fixed in master but we can't update channels now due to new way Hydra builds packages. You can cherry-pick commit https://github.com/NixOS/nixpkgs/pull/21102/commits/c8c6ff4a96f1216fdb9c1fae6002b12d1b8deacf from [the PR](https://github.com/NixOS/nixpkgs/pull/21102) to get it faster.
