From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: provide multiple src url mirrors
Date: Tue, 12 Jun 2018 12:36:33 +0000
Message-ID: <41871.c396573728@nixpkgs.nixlore.dev>
In-Reply-To: <41871@nixpkgs.nixlore.dev>
References: <41871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41871#issuecomment-396573728
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why this is necessary for a single package unless the standard download site fails really often. After all the source is only downloaded once and then cached until the hash changes...

Also there's a trust issue with non-official mirrors because of the "trust on first use"  process most people use for updating source hashes.
