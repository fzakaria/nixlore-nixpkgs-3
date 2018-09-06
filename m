From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Thu, 06 Sep 2018 17:01:46 +0000
Message-ID: <38698.c419168489@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-419168489
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice I merged `master` into `pgsql-fixes` in [LumiGuide:pgsql-fixes-master-merge](https://github.com/NixOS/nixpkgs/compare/master...LumiGuide:pgsql-fixes-master-merge) and fixed the conflicts. `nix-build nixos/tests/postgresql.nix` succeeds.

However, I realize it might actually be better to rebase `pgsql-fixes` on `master` to make it easier to cherry-pick the commits on `release-18.09` later on if we decide that we want to do that. I'll do that later this evening.
