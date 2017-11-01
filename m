From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arcanist fails to build on macOS because of failing dependency php-7.1.9
Date: Wed, 01 Nov 2017 05:15:33 +0000
Message-ID: <31059.c340981156@nixpkgs.nixlore.dev>
In-Reply-To: <31059@nixpkgs.nixlore.dev>
References: <31059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31059#issuecomment-340981156
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case `stdenv.cc.isClang` is probably more correct, but yes that looks good.
