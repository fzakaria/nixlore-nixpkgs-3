From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sun, 03 Mar 2019 21:18:20 +0000
Message-ID: <52255.c469065323@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-469065323
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I admit I've read almost nothing from this thread so far :-/  but I tried this PR with `? true` everywhere, and ghc won't even compile.  I'm getting `file number 1 already allocated`; perhaps you know more, as I noticed [this thread](http://haskell.1045720.n5.nabble.com/GHC-15955-Cannot-get-debugging-symbols-for-compiled-c-sources-td5886714.html).  Maybe I'm doing something wrong, though...
