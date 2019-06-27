From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] parity: 2.4.6 -> 2.4.8, parity-beta: 2.5.1 -> 2.5.3
Date: Thu, 27 Jun 2019 02:38:53 +0000
Message-ID: <63011.c506133251@nixpkgs.nixlore.dev>
In-Reply-To: <63011@nixpkgs.nixlore.dev>
References: <63011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63011#issuecomment-506133251
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam Thanks for the review.
I could build `partiy` and `parity-beta` with `nix-build -A parity` and `nix-build -A parity-beta`.
```
user@local:~ ➔ ./result/bin/parity --version
Parity Ethereum
  version Parity-Ethereum/v2.4.8-stable/x86_64-linux-gnu/rustc1.34.2
Copyright 2015-2019 Parity Technologies (UK) Ltd.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>.
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

By Wood/Paronyan/Kotewicz/Drwięga/Volf
   Habermeier/Czaban/Greeff/Gotchac/Redmann
```
