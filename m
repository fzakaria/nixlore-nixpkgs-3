From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: Port more tests
Date: Fri, 31 Jan 2020 00:09:57 +0000
Message-ID: <78556.r351226176@nixpkgs.nixlore.dev>
In-Reply-To: <78556@nixpkgs.nixlore.dev>
References: <78556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78556#pullrequestreview-351226176
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've reviewed
* `buildbot.nix`
* `ihatemoney.nix`

and I'm pretty confident in them.

I did look over the `testScript` in `keymap.nix` and it looks fine, but the quoting stuff is a bit fuzzy for me. So I think someone more familiar with that specific test should look at it.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
