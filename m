From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Mon, 30 Sep 2024 06:24:35 +0000
Message-ID: <61580.c2382213677@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-2382213677
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that mean we can build `libpq`-only with meson without manual `make` hackery

Unfortunately, at least right now, not. I didn't even find a way to do this **with** meson hackery, yet. So we should probably settle for a autoconf build at first and then iterate later.
