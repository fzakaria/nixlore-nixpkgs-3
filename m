From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] gnupg: change default keyserver to non-SKS
Date: Wed, 03 Jul 2019 16:48:23 +0000
Message-ID: <63964.c508171328@nixpkgs.nixlore.dev>
In-Reply-To: <63964@nixpkgs.nixlore.dev>
References: <63964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63964#issuecomment-508171328
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree with all of dkg's points. This is only going to get worse, and
inaction puts our users at risk at some random future time when
somebody tries to attack them. Mitigating the issue will at least give
our users clear steps to take, and we can communicate, rather than
allowing a third party to disrupt them.

>  "mail.app crashes" (probably not relevant for nixos)

FWIW Nixpkgs also supports macOS, so we should are concerned about this.

> I don't understand NixOS' "attribute names" so i can't comment on that part.

Think of it like a package name in other systems. It's how you refer to
a package to install it.
