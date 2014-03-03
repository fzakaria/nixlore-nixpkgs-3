From: "civodul" <civodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Mon, 03 Mar 2014 12:45:11 +0000
Message-ID: <1434.c36506584@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-36506584
X-GitHub-Login: civodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Howdy!

FWIW, the approach taken in Guix is described at:

  https://lists.gnu.org/archive/html/bug-guix/2013-01/msg00041.html

We found out about limitations though:

  https://lists.gnu.org/archive/html/guix-devel/2014-02/msg00141.html

Presumably we’ll end up building Bash from within the glibc derivation.

Ludo’.
