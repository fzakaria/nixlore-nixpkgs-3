From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: KMonad
Date: Wed, 09 Sep 2020 01:05:05 +0000
Message-ID: <84550.c689235158@nixpkgs.nixlore.dev>
In-Reply-To: <84550@nixpkgs.nixlore.dev>
References: <84550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84550#issuecomment-689235158
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@david-janssen Most Haskell packages here in nixpkgs are automatically pulled from Hackage and built with dynamic-linking, so having static packages doesn't really help us.

However, there are many non-Nix users (especially Non-Haskellers) that usually like having statically linked binaries available.
