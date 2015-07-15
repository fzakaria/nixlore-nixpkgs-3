From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-prefetch-hg command does not work on darwin
Date: Wed, 15 Jul 2015 10:21:15 +0000
Message-ID: <8174.c121568016@nixpkgs.nixlore.dev>
In-Reply-To: <8174@nixpkgs.nixlore.dev>
References: <8174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8174#issuecomment-121568016
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just finished build of `nix-prefetch-scripts` on latest master, had to cherry-pick the commit 616ed6ee152ac16dd617fbbab2ee275e2e36d401 on top of it. Then it worked, so I guess we will see this soon fixed. :-)
