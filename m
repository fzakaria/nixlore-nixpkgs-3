From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mythes: doesn't build on master
Date: Tue, 04 Dec 2018 01:56:38 +0000
Message-ID: <51297.c443940525@nixpkgs.nixlore.dev>
In-Reply-To: <51297@nixpkgs.nixlore.dev>
References: <51297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51297#issuecomment-443940525
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing hunspell's Makefile.am should be a proper solution, I think.
(As well, as ``sed -i Makefile.am "/noinst_PROGRAMS/d" `` in mythes)

(regarding .la files, I believe they can be just removed, as most major distros do)

I personally pushing some urgent fixes, because I won't have libreoffice build broken in master.
Now, let's do proper solution
