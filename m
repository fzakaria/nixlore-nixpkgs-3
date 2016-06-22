From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Additional binary caches for unusual flags
Date: Wed, 22 Jun 2016 18:11:19 +0000
Message-ID: <16190.c227829929@nixpkgs.nixlore.dev>
In-Reply-To: <16190@nixpkgs.nixlore.dev>
References: <16190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16190#issuecomment-227829929
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> of such options can be generated and discovered easier

It would be great!

> it would require me to wait longer when upgrading packages.

Yeah. It's a main disadvantage: just few custom options and you forced to wait a lot till the whole system will build from sources. Currently there progress with qt5, as I know (ability set qtGtkStyle for qt5 applications without recompilation).

Not sure how, but this somehow done in binary-based distributions (each flag implemented by little separate package).
