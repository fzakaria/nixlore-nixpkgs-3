From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: ensure multiprocessing being built with darwin sandbox
Date: Thu, 22 Oct 2015 04:54:58 +0000
Message-ID: <10111.c150105921@nixpkgs.nixlore.dev>
In-Reply-To: <10111@nixpkgs.nixlore.dev>
References: <10111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10111#issuecomment-150105921
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed by fixing Darwin sandbox in Nix 1.11 by https://github.com/NixOS/nix/pull/562
