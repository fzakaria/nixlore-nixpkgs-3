From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: remove unnecessary patch
Date: Sat, 31 Mar 2018 02:56:13 +0000
Message-ID: <38066.c377660832@nixpkgs.nixlore.dev>
In-Reply-To: <38066@nixpkgs.nixlore.dev>
References: <38066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38066#issuecomment-377660832
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added this patch because the original patches disappeared from the Debian mirror. In fact, it is the same patches below:

https://github.com/jcpetkovich/overlay-petkovich/blob/master/app-text/calibre/files/calibre-2.9.0-no_updates_dialog.patch

https://gitweb.gentoo.org/repo/gentoo.git/plain/app-text/calibre/files/

The reason, as the patch name suggests, is to prevent Calibre to search for updates. I will look at it later.
