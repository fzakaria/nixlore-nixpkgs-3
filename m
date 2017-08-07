From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing autoreconf phase in i3 derivation ?
Date: Mon, 07 Aug 2017 08:37:46 +0000
Message-ID: <27986.c320604224@nixpkgs.nixlore.dev>
In-Reply-To: <27986@nixpkgs.nixlore.dev>
References: <27986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27986#issuecomment-320604224
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>My guess is that because autoreconf is not run (but I don't understand why without my overlay it would work).

i3 is usually built from a release tarball which includes the configure script.
