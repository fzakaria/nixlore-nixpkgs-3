From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: get source via https instead of plain http
Date: Mon, 13 Mar 2017 13:22:26 +0000
Message-ID: <23840.c286105034@nixpkgs.nixlore.dev>
In-Reply-To: <23840@nixpkgs.nixlore.dev>
References: <23840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23840#issuecomment-286105034
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does nix-prefetch-url verify certificates? That would be necessary for bootstrapping the hash.

https would be still useful for `nix-prefetch-url -A spotify.src` in this case.
