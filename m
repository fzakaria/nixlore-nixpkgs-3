From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: provide a default pager for "psql"
Date: Wed, 05 Feb 2014 13:02:36 +0000
Message-ID: <1681.c34163529@nixpkgs.nixlore.dev>
In-Reply-To: <1681@nixpkgs.nixlore.dev>
References: <1681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1681#issuecomment-34163529
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Because it creates an unnecessary dependency on "less". Why would we want that when it already works (via $PAGER)? By the same argument, we should patch any program that uses $EDITOR to depend on Emacs.

Changing "more" to "less" is fine though.
