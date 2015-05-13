From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin can't unpack nghttp2-0.7.13.tar.xz because there's no xz in stdenv
Date: Wed, 13 May 2015 17:03:11 +0000
Message-ID: <7825.c101747648@nixpkgs.nixlore.dev>
In-Reply-To: <7825@nixpkgs.nixlore.dev>
References: <7825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101747648
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beats me! It might not be, but early bootstrap phases are the only part of the stdenv that I can think of that don't have `xz`. Perhaps someone added a different `fetch*` routine that indirectly uses `nghttp2`?
