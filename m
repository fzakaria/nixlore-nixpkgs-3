From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: ensure multiprocessing being built with darwin sandbox
Date: Mon, 28 Sep 2015 12:55:30 +0000
Message-ID: <10111.c143736608@nixpkgs.nixlore.dev>
In-Reply-To: <10111@nixpkgs.nixlore.dev>
References: <10111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10111#issuecomment-143736608
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar 
- another multiprocessing related sandbox issue https://github.com/NixOS/nixpkgs/issues/10091
- bash fails to build every now and then and and I'm clueless why https://github.com/NixOS/nixpkgs/issues/10098
- current nodejs fails https://github.com/NixOS/nixpkgs/issues/10109
- guile and some other fail because of a libtool issue discussed at ##nix-darwin but I missed the discussion and am unable to see the real reason, because bash is failing again (it didn't fail last time...); I will file individual issues once; @gridaphobe probably knows more about that
