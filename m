From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-browsed: build with Avahi
Date: Thu, 12 Mar 2015 09:58:29 +0000
Message-ID: <6770.c78451524@nixpkgs.nixlore.dev>
In-Reply-To: <6770@nixpkgs.nixlore.dev>
References: <6770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6770#issuecomment-78451524
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you test these changes?

I think the `--enable-avahi` configure flag [is missing](https://projects.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/cups-filters) and maybe also `-with-browseremoteprotocols=DNSSD,CUPS`
