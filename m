From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: fix package sets based on integer-simple
Date: Wed, 11 Jul 2018 16:56:24 +0000
Message-ID: <43367.c404239831@nixpkgs.nixlore.dev>
In-Reply-To: <43367@nixpkgs.nixlore.dev>
References: <43367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43367#issuecomment-404239831
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @nh2 -- somewhat relevant for static linking, especially re:any issues encountered using libgmp (technical or due to licensing (?)).

Might make sense to have a GHC with dependencies containing static libraries (perhaps in addition to shared ones) to make it easier to statically link... things like gmp/zlib/ncurses (and libc if using glibc?).

Anyway the other PR I submitted today is likely much more relevant, ping incoming :).
