From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some documentation for quicklisp packages
Date: Fri, 21 May 2021 21:10:14 +0000
Message-ID: <26747.c846261628@nixpkgs.nixlore.dev>
In-Reply-To: <26747@nixpkgs.nixlore.dev>
References: <26747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26747#issuecomment-846261628
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, it looks like `nix-shell` sets everything needed when given native libs as build inputs, except for `LD_LIBRARY_PATH` and `CPATH` (looking at the Quicklisp-scraping `shell.nix`)
