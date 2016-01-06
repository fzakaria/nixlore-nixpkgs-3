From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: change python version detection
Date: Wed, 06 Jan 2016 20:01:49 +0000
Message-ID: <8125.c169441935@nixpkgs.nixlore.dev>
In-Reply-To: <8125@nixpkgs.nixlore.dev>
References: <8125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8125#issuecomment-169441935
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Complete rewrite, much simpler, no changes to X.

The python3 specific stuff (python3Support, etc) was removed entirely, in favor of a simple if/else statement using `python ? isPy3`.
