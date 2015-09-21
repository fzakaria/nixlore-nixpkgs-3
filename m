From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: Add prefetcher for github
Date: Mon, 21 Sep 2015 19:45:26 +0000
Message-ID: <9978.c142088948@nixpkgs.nixlore.dev>
In-Reply-To: <9978@nixpkgs.nixlore.dev>
References: <9978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9978#issuecomment-142088948
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga `nix-prefetch-github --owner jagajaga --repo myPackage --rev v0.1` vs. `nix-prefetch-git https://github.com/jagajaga/myPackage/archive/v0.1.tar.gz`

That's it I guess. Anyways, with my patches from linked PR to this PR, we could build a script where you can pass `github.com/jagajaga/myPackage` and `v0.1` (or with the more complex urls from savannah) and it automatically finds out what you're trying to download.

But yeah, I don't know whether we want something like that. Pasting in the URL is propably enough. Maybe @avnik can explain? :smile:
