From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Sun, 19 Aug 2018 14:33:25 +0000
Message-ID: <45328.r147460620@nixpkgs.nixlore.dev>
In-Reply-To: <45328@nixpkgs.nixlore.dev>
References: <45328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328#pullrequestreview-147460620
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generator script attempts to use a caching feature of `nix-prefetch-url` which no longer exists. Every time it's run it downloads everything from scratch.
