From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Neovim: 0.3.8 -> 0.4.2
Date: Mon, 16 Sep 2019 14:08:10 +0000
Message-ID: <68882.c531793519@nixpkgs.nixlore.dev>
In-Reply-To: <68882@nixpkgs.nixlore.dev>
References: <68882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68882#issuecomment-531793519
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for this, but you used an older version of my work. We can use the shared library instead of the static one, and I put that output under the `passthru` for `luv` so as not to clutter the lua package set.

I rebased your package update onto my newer branch, please have a look: https://github.com/NixOS/nixpkgs/compare/master...gloaming:neovim/0.4.2
