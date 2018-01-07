From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jupyterhub
Date: Sun, 07 Jan 2018 20:51:44 +0000
Message-ID: <31871.c355851712@nixpkgs.nixlore.dev>
In-Reply-To: <31871@nixpkgs.nixlore.dev>
References: <31871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31871#issuecomment-355851712
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis @FRidh - after much discussion and wrangling with a complicated commit history, I think I managed to address the required fixes to https://github.com/NixOS/nixpkgs/pull/31950 and pushed them back into this PR. Hopefully its now in order. Note that squashing was not as easy in all cases without losing contribution history, so this is about as good as I can get it.

@aborsu - that is awesome but I think that should become a separate PR - one for the package and one for the module -no?
