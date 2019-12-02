From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poppler: 0.81.0 -> 0.83.0
Date: Mon, 02 Dec 2019 22:13:46 +0000
Message-ID: <74558.c560724330@nixpkgs.nixlore.dev>
In-Reply-To: <74558@nixpkgs.nixlore.dev>
References: <74558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74558#issuecomment-560724330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded this directly to 0.83.0, changelogs:

* https://lists.freedesktop.org/archives/poppler/2019-October/014027.html
* https://lists.freedesktop.org/archives/poppler/2019-November/014066.html

Had to patch TeXLive since it did not build. cc @dtzWill 

Successfully ran:

`nix-build -A cups-filters -A texlive.bin.core -A poppler -A poppler_min -A poppler_gi -A poppler_utils -A libsForQt5.poppler`
