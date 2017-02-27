From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unbound 1.5.10 -> 1.6.0
Date: Mon, 27 Feb 2017 15:58:50 +0000
Message-ID: <21526.c282761695@nixpkgs.nixlore.dev>
In-Reply-To: <21526@nixpkgs.nixlore.dev>
References: <21526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21526#issuecomment-282761695
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will probably be preferable to switch unbound directly to nettle instead of gnutls, especially as gnutls does depend on nettle anyway.  Debian [has done that](https://packages.debian.org/stretch/libunbound2) in testing already.
