From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 0.1.2 -> 0.2.0
Date: Sat, 23 Jun 2018 12:54:49 +0000
Message-ID: <42395.c399676141@nixpkgs.nixlore.dev>
In-Reply-To: <42395@nixpkgs.nixlore.dev>
References: <42395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42395#issuecomment-399676141
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I get the same error when building from the nix-du repo directly: `$  nix build -f https://github.com/symphorien/nix-du/archive/master.tar.gz` (from my command history :grin:). That doesn't mean much if the repo doesn't pin nixpkgs revision used, but thought I'd mention anyway.
