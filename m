From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 02 Sep 2019 01:02:51 +0000
Message-ID: <60788.c526969670@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-526969670
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've written [a test for this module](https://github.com/happy-river/nixpkgs/tree/mastodon-test) which verifies that the web server comes up.  Feel free to incorporate it into this pull request. I plan on writing another test which runs Mastodon's test suite, which needs to be run in a NixOS test because it requires postgresql and redis.
