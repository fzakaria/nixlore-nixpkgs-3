From: "dbrgn" <dbrgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tealdeer: 1.2.0 -> 1.3.0
Date: Fri, 28 Feb 2020 16:39:23 +0000
Message-ID: <81226.c592594745@nixpkgs.nixlore.dev>
In-Reply-To: <81226@nixpkgs.nixlore.dev>
References: <81226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81226#issuecomment-592594745
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if there's a reason we don't ship crates with logging features by default

The logging feature is custom to tealdeer, most people won't need it and without it there are less dependencies and the binary is a bit smaller. However, it wouldn't hurt to enable it in nix either.
