From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc has perl in closure
Date: Thu, 22 Oct 2015 16:22:42 +0000
Message-ID: <10541.c150279062@nixpkgs.nixlore.dev>
In-Reply-To: <10541@nixpkgs.nixlore.dev>
References: <10541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10541#issuecomment-150279062
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC(I) is a compiler/interpreter, so I don't think it matters much for that to depend on perl, especially when ghc has ~1 GB by itself. However, if we have stuff only depending on so-libs from GHC, those do seem worth splitting out.
