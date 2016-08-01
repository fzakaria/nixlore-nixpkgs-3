From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rustcBeta: Fix build
Date: Mon, 01 Aug 2016 10:49:57 +0000
Message-ID: <17316.c236549274@nixpkgs.nixlore.dev>
In-Reply-To: <17316@nixpkgs.nixlore.dev>
References: <17316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17316#issuecomment-236549274
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin: `nix-build -A rustStable` worked for me
darwin: `nix-build -A rustBeta` failed with error that @globin repoted

building rustUnstable right now.

@the-kenny why does it try to build rust-beta when i trigger `nix-build -A rustUnstable`? didn't check the expressions, just asking if this is expected.
