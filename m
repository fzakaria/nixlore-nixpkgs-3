From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.attr.out contains no libraries
Date: Thu, 13 Dec 2018 18:47:38 +0000
Message-ID: <51923.c447077370@nixpkgs.nixlore.dev>
In-Reply-To: <51923@nixpkgs.nixlore.dev>
References: <51923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51923#issuecomment-447077370
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentoo has a shim for attr/xattr.h:

https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-apps/attr/files/xattr-shim.h

You can also try bumping acl to v2.2.53.
