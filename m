From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.383 -> 1.1.414
Date: Thu, 18 Jan 2018 11:03:11 +0000
Message-ID: <33901.c358613410@nixpkgs.nixlore.dev>
In-Reply-To: <33901@nixpkgs.nixlore.dev>
References: <33901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33901#issuecomment-358613410
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92  I started it by executing `nix-build -A rstudio` then `./result/bin/rstudio`.
So the only correct way to test `rstudio` is to install it to user profile via `nix-env`? It indeed works for me.
