From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Mon, 28 Oct 2019 11:56:37 +0000
Message-ID: <66978.c546913556@nixpkgs.nixlore.dev>
In-Reply-To: <66978@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#issuecomment-546913556
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I'd like it if every commit is one that won't trip up anybody when bisecting. So that in all of them eval still succeeds, the manual build successfully and things like that. So I'd do one commit for adding maintainer, one for the `*-init.nix` module, one for the `*-config.nix` and one for `*-image.nix`.
