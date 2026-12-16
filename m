From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: --specialisation fails when used with --target-host and --build-host
Date: Wed, 16 Dec 2026 13:03:17 +0000
Message-ID: <603183.c7771562281@nixpkgs.nixlore.dev>
In-Reply-To: <603183@nixpkgs.nixlore.dev>
References: <603183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603183#issuecomment-7771562281
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216130317.ybOgO4EVennSr7YugkHKGEbuAf_0Oe1F3tKmIN5NXw0@z>

Can you open a PR? I think that we can probably remove that check, it is kinda redundant.

Edit: actually I think we need to keep that check for rollbacks.
