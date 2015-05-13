From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin can't unpack nghttp2-0.7.13.tar.xz because there's no xz in stdenv
Date: Wed, 13 May 2015 16:13:44 +0000
Message-ID: <7825.c101729777@nixpkgs.nixlore.dev>
In-Reply-To: <7825@nixpkgs.nixlore.dev>
References: <7825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101729777
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think back in the days when I wrote that stdenv, there was no `xz` in the early bootstrap phases of the linux stdenv either, which was my model for the new darwin one. They all have an `xz` by the end of the bootstrapping, of course, but in the past `xz` wasn't needed in the earlier phases. It shouldn't be hard to add, but I don't have time to do that. Perhaps if you ask in ##nix-darwin on freenode, you'll get someone who knows what to do.
