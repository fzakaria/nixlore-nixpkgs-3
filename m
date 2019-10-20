From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Sun, 20 Oct 2019 13:21:34 +0000
Message-ID: <71291.c544251701@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-544251701
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There must be something different in play. The rebuild is still triggered when the four commits are cherry-picked onto nixos-unstable, but on just unstable, everything is cached.

Yup. That's why I'm puzzled.

> Seems pebble might be much easier to use in the test - we'll give it a try. Thanks @aszlig for the pointer!

+1. Will have a go to this tonight (CEST).
