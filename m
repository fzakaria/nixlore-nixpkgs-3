From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow passing compiler options to writeHaskell?
Date: Mon, 07 Sep 2020 17:32:53 +0000
Message-ID: <56000.c688449306@nixpkgs.nixlore.dev>
In-Reply-To: <56000@nixpkgs.nixlore.dev>
References: <56000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56000#issuecomment-688449306
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can that be done via overriding `mkDerivation`?

Unfortunately not (at least not without rewriting half of the derivation).
