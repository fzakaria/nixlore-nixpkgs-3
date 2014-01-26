From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: add support for altcoins, add litecoin, namecoin and dogecoin, add nixos module
Date: Sun, 26 Jan 2014 23:51:28 +0000
Message-ID: <1375.c33334882@nixpkgs.nixlore.dev>
In-Reply-To: <1375@nixpkgs.nixlore.dev>
References: <1375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1375#issuecomment-33334882
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about having a configuration variable "bitcoin.gui"?  Then configurePhase could be (if gui then "qmake" else ""), and so on.  I can take a look at it if you like, but maybe not today.

A side note: don't both versions build bitcoind?  I think bitcoind should be installed even when you choose the gui version.
