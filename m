From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Fri, 29 May 2020 17:21:45 +0000
Message-ID: <73795.c636089867@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-636089867
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sauyon That is already there, see the full listing:

:facepalm: indeed, I'd assumed it wasn't because as it was before fontconfig never used its own `fonts.conf` (and therefore never included fonts installed by nix). I think I'd even be ok with not including system fonts for purity since now the ones installed via nix should be available.
