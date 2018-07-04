From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-closure: needs build system mkdir and jq
Date: Wed, 04 Jul 2018 23:18:40 +0000
Message-ID: <42794.c402570789@nixpkgs.nixlore.dev>
In-Reply-To: <42794@nixpkgs.nixlore.dev>
References: <42794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42794#issuecomment-402570789
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you verify that the OVA still works in VirtualBox? It's built with nix-build nixos/release-combined.nix -A nixos.ova

It builds and boots into Plasma.  I assume that's what it's supposed to do

> Also, you checked the Tested via one or more NixOS test(s) box, but I don't see any relevant test?

I didn't intend to check any of them, because I haven't tested via any nixos tests, and i can't see any of them are checked - maybe some kind of browser weirdness?
