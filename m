From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: respect NIX_SSL_CERT_FILE, remove 3.5.10 on darwin
Date: Mon, 22 Apr 2019 09:06:12 +0000
Message-ID: <58611.c485370584@nixpkgs.nixlore.dev>
In-Reply-To: <58611@nixpkgs.nixlore.dev>
References: <58611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58611#issuecomment-485370584
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented the `$NIX_SSL_CERT_FILE` patch.  I'm quite confident it will all be OK, but I can't test Darwin.  I did test it overrides the store on x86_64-linux (in my case it's useful for tests running in nix builds).
@GrahamcOfBorg build gnutls
