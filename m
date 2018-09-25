From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc*: fix libgomp (OpenMP) to work w/musl, don't build DSO using initial-exec
Date: Tue, 25 Sep 2018 05:24:51 +0000
Message-ID: <47309.c424211195@nixpkgs.nixlore.dev>
In-Reply-To: <47309@nixpkgs.nixlore.dev>
References: <47309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47309#issuecomment-424211195
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @nh2 -- this should fix the Cython problem you encountered over on https://github.com/nh2/static-haskell-nix/issues/6#issuecomment-421852854 .  If it doesn't then one of the minor updates is needed first, but I'll have the answer to that in a few minutes-- cython tests take a long time :3.
