From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trivial: treewide: random noop cleanups
Date: Wed, 05 Sep 2018 19:01:16 +0000
Message-ID: <46076.c418844394@nixpkgs.nixlore.dev>
In-Reply-To: <46076@nixpkgs.nixlore.dev>
References: <46076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46076#issuecomment-418844394
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this need an alias.nix entry? Not sure whether this was intended to be user-exposed.

Yes it was, you'd have to use it if you want to override `emacs` in your config. Like, say, enable gtk3.
