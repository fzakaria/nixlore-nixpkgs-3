From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin can't unpack nghttp2-0.7.13.tar.xz because there's no xz in stdenv
Date: Wed, 13 May 2015 13:53:14 +0000
Message-ID: <7825.c101670260@nixpkgs.nixlore.dev>
In-Reply-To: <7825@nixpkgs.nixlore.dev>
References: <7825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101670260
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well it is there. Line 108 of `stdenv/darwin/defualt.nix`. The question is why its not being picked up.
