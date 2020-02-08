From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnsgif needs to be exposed for other packages (imv)
Date: Sat, 08 Feb 2020 08:11:39 +0000
Message-ID: <79503.c583714684@nixpkgs.nixlore.dev>
In-Reply-To: <79503@nixpkgs.nixlore.dev>
References: <79503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79503#issuecomment-583714684
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably not needed. It looks like `libnsgif` defaulted to disabled in the old makefile, so we can just disable it in `mesonFlags`.
