From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.datatable: fix darwin build
Date: Thu, 01 Aug 2019 17:54:12 +0000
Message-ID: <65613.c517392805@nixpkgs.nixlore.dev>
In-Reply-To: <65613@nixpkgs.nixlore.dev>
References: <65613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65613#issuecomment-517392805
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing openmp breaks the build, but I may the add the others since I'm assuming they will be needed at runtime anyway.
> 
> Other than that, I don't have a good way to test this package actually works :(

The tests pass. I've also checked the linked dynamic libraries and they look good.
