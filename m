From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: Fix consistency check
Date: Mon, 18 Nov 2019 11:42:39 +0000
Message-ID: <73577.r318271086@nixpkgs.nixlore.dev>
In-Reply-To: <73577@nixpkgs.nixlore.dev>
References: <73577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73577#pullrequestreview-318271086
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've confirmed on my server that the Integrity check now passes. Thank you!

I did notice something that was not your doing while reviewing that might as well be fixed right now... [There's a typo here](https://github.com/NixOS/nixpkgs/blob/99c0fe5ab3c5b635702f5ee19cca1c1f7c9d6981/pkgs/servers/web-apps/matomo/default.nix#L55) `s/evertything/everything/`
