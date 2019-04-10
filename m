From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: respect NIX_SSL_CERT_FILE, remove 3.5.10 on darwin
Date: Wed, 10 Apr 2019 07:15:46 +0000
Message-ID: <58611.c481565201@nixpkgs.nixlore.dev>
In-Reply-To: <58611@nixpkgs.nixlore.dev>
References: <58611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58611#issuecomment-481565201
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess your approach may work if we supplement it by honoring that variable &ndash; I suppose that's how other SSL stuff works on nixpkgs darwin?  (I can't really judge the risk in using the system libraries for this.  My NixOS doesn't define the variable, so I suppose the `/etc/ssl` fallback needs to be there anyway.)
