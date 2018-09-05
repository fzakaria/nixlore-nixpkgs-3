From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trivial: treewide: random noop cleanups
Date: Wed, 05 Sep 2018 17:22:06 +0000
Message-ID: <46076.c418811751@nixpkgs.nixlore.dev>
In-Reply-To: <46076@nixpkgs.nixlore.dev>
References: <46076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46076#issuecomment-418811751
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes actually. See https://github.com/NixOS/nixpkgs/commit/54282b9610e80b1ed93136319e24cb79c5bbcc33 my TODO exists because it should go back to being just a simple `inherit`. I only made it weird in order to avoid a mass rebuild; I thought I had done the cleanup but I guess I had not.
