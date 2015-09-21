From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: Add prefetcher for github
Date: Mon, 21 Sep 2015 19:56:53 +0000
Message-ID: <9978.c142092355@nixpkgs.nixlore.dev>
In-Reply-To: <9978@nixpkgs.nixlore.dev>
References: <9978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9978#issuecomment-142092355
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `nix-prefetch-git https://github.com/jagajaga/myPackage/archive/v0.1.tar.gz` we have `nix-prefetch-url`. For git repos we have `nix-prefetch-git`. I think this is not so much useful.
