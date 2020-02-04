From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/customisation.nix: add addToPassthru
Date: Tue, 04 Feb 2020 19:06:46 +0000
Message-ID: <77466.c582066017@nixpkgs.nixlore.dev>
In-Reply-To: <77466@nixpkgs.nixlore.dev>
References: <77466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77466#issuecomment-582066017
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm I often do `some-derivation // { foo = foo; }` to add "passthru"s to derivations, which works, but only as long as you don't do any `.override`'s on it.
