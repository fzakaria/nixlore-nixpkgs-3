From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: debian-style version comparison
Date: Thu, 30 Aug 2018 18:48:53 +0000
Message-ID: <45801.c417427381@nixpkgs.nixlore.dev>
In-Reply-To: <45801@nixpkgs.nixlore.dev>
References: <45801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45801#issuecomment-417427381
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No please. Nix is not a general-purpose language. We should not do any non-trivial parsing in Nix expressions.

It's also not clear to me *why* we would need Debian-style version comparisons.
