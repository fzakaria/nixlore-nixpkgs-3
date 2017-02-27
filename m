From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unbound 1.5.10 -> 1.6.0
Date: Mon, 27 Feb 2017 15:46:28 +0000
Message-ID: <21526.c282757735@nixpkgs.nixlore.dev>
In-Reply-To: <21526@nixpkgs.nixlore.dev>
References: <21526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21526#issuecomment-282757735
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this leads to a surprising dependency of gnutls on openssl :-) libgnutls-dane.so -> libunbound.so -> libssl.so
