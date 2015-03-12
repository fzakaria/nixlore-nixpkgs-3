From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-browsed: build with Avahi
Date: Thu, 12 Mar 2015 10:09:47 +0000
Message-ID: <6770.c78453078@nixpkgs.nixlore.dev>
In-Reply-To: <6770@nixpkgs.nixlore.dev>
References: <6770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6770#issuecomment-78453078
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about `cups` ? (not `cups-filters`). [Debian](http://anonscm.debian.org/cgit/printing/cups.git/tree/debian/rules) and [Arch Linux](https://projects.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/cups) also build it with avahi support.
