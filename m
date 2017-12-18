From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Mon, 18 Dec 2017 19:35:25 +0000
Message-ID: <32516.c352534760@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352534760
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine they already have a derivation that builds `cardano-sl`. `cardano-sl` is the "backend" of the wallet, it is the node.

The Daedalus wallet is really two components: a node with a rest API and a "front-end" JS app (named Daedalus).
