From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLib setup hook does not move schemas
Date: Tue, 14 Aug 2018 22:49:22 +0000
Message-ID: <45043.c413040624@nixpkgs.nixlore.dev>
In-Reply-To: <45043@nixpkgs.nixlore.dev>
References: <45043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45043#issuecomment-413040624
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the change from `$out` to ${!outputLib}` here: https://github.com/NixOS/nixpkgs/commit/55b7d3a181f644586bfc4c6ee5be0dd2a213a733
