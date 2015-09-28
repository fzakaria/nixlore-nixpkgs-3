From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: ensure multiprocessing being built with darwin sandbox
Date: Mon, 28 Sep 2015 12:58:26 +0000
Message-ID: <10111.c143737128@nixpkgs.nixlore.dev>
In-Reply-To: <10111@nixpkgs.nixlore.dev>
References: <10111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10111#issuecomment-143737128
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be unable to build python26 right now with simply `nix-shell '<nixpkgs>' -A python26 --run python` because https://github.com/NixOS/nixpkgs/issues/10098 (garbage collecting and building everything worked yesterday, but it takes hours on my "build everything with sandbox" setup)
