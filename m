From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samurai: init at 1.0
Date: Thu, 13 Feb 2020 06:24:25 +0000
Message-ID: <77140.c585571815@nixpkgs.nixlore.dev>
In-Reply-To: <77140@nixpkgs.nixlore.dev>
References: <77140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77140#issuecomment-585571815
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With some patches in recent git, `compdb` is added! Leaving for a separate PR, but if anyone is interested I've put together needed bits to use `samu` for build instead of ninja (various motivations, but especially interesting for much reduced dep tree (notably no python needed-- which for nixpkgs might be useful for slimmer bootstrapping):

Anyway, for the curious/interested: https://github.com/dtzWill/nixpkgs/tree/experimental/samurai-setup-hook .
