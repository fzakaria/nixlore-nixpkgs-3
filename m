From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add non-root temporary FHS chrootenv
Date: Thu, 05 Feb 2015 17:40:20 +0000
Message-ID: <6177.c73090586@nixpkgs.nixlore.dev>
In-Reply-To: <6177@nixpkgs.nixlore.dev>
References: <6177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6177#issuecomment-73090586
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch, not now ~_^. `buildEnv` does the same thing, I don't think we should build these environments on Hydra, too.
P.S.: Just remembered, Steam is unfree, so these builds shouldn't be cached at all.
