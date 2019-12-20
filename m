From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: fix cargoSha256 (again)
Date: Fri, 20 Dec 2019 20:56:55 +0000
Message-ID: <76060.c568085134@nixpkgs.nixlore.dev>
In-Reply-To: <76060@nixpkgs.nixlore.dev>
References: <76060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76060#issuecomment-568085134
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also curious why this change didn't affect all rust packages. For example, it doesn't look as though `exa` broke with the update.
