From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromium: replace update.nix with Python impl
Date: Thu, 27 Aug 2020 10:27:09 +0000
Message-ID: <72932.c681864036@nixpkgs.nixlore.dev>
In-Reply-To: <72932@nixpkgs.nixlore.dev>
References: <72932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72932#issuecomment-681864036
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This needs another rebase,

Done. Our chromiumDev was out of date, so I added a separate commit bumping that with the old one before running the new one so it wasn’t just upgraded silently.

> and I'd propose making `update.py` executable.

It already is?
