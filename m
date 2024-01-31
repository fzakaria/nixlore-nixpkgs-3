From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghc` does not support Unicode, reports locale encoding ASCII.
Date: Wed, 31 Jan 2024 23:34:13 +0000
Message-ID: <64603.c1920177664@nixpkgs.nixlore.dev>
In-Reply-To: <64603@nixpkgs.nixlore.dev>
References: <64603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64603#issuecomment-1920177664
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: I think one can make the program locale independent by calling `setLocaleEncoding utf8`. (compare https://hackage.haskell.org/package/base-4.19.0.0/docs/GHC-IO-Encoding.html#v:setLocaleEncoding)
