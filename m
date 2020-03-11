From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Wed, 11 Mar 2020 05:56:00 +0000
Message-ID: <79975.c597457303@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-597457303
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Note that this isn't a forced option; we can keep the old fetcher on 20.03 if we want to, it's just inconvenient for maintainers cherry-picking backport commits if we do so.

How inconvenient is mix-and-match, i.e. backporting the existence of the new fetcher and allowing maintainers to decide whether to migrate the backported packages for simpler backporting?
