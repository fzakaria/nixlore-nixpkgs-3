From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Clamsmtp package and module
Date: Mon, 01 Jan 2018 15:59:13 +0000
Message-ID: <33230.c354660499@nixpkgs.nixlore.dev>
In-Reply-To: <33230@nixpkgs.nixlore.dev>
References: <33230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33230#issuecomment-354660499
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shame on me. Somehow when testing I didn't notice this...

Now it looks like `clamsmtp` works with `clamdscan` and without `PrivateTmp`, meaning https://github.com/NixOS/nixpkgs/pull/33228 is no longer required for this module to work to full capacity.

Thanks! :)
