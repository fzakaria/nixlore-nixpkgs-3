From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Fri, 11 May 2018 20:07:37 +0000
Message-ID: <38698.c388472435@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-388472435
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also hoping to add a `postgresqlWithPackages` function, so you could use postgres without NixOS, but with NIX_LIBDIR properly set up -- unfortunately this either requires some unsavory duplication of code between Nixpkgs and NixOS to retain backwards compatibility.

I believe I have a WIP patch for this, so I may add it as well.
