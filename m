From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin can't unpack nghttp2-0.7.13.tar.xz because there's no xz in stdenv
Date: Wed, 13 May 2015 17:08:20 +0000
Message-ID: <7825.c101748732@nixpkgs.nixlore.dev>
In-Reply-To: <7825@nixpkgs.nixlore.dev>
References: <7825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101748732
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, we do that in quite a few expressions for packages involved during bootstrap. So *.bz2 source, I guess, as we probably want http2 in fetchurl.
