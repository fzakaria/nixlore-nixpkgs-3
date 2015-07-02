From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to add a new package for texLiveAggregationFun
Date: Thu, 02 Jul 2015 16:40:33 +0000
Message-ID: <8604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8604
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to have latex-preview in my texLive environment.
1. I have an auctex-build, which creates proper looking
   
   /nix/store/csijwf01grvjndbwciclkbwvml1qvlv3-auctex-11.88/share/texmf-dist/tex/latex/preview/preview.sty
2. I add that derivation into texLiveAggregationFun paths
3. Yet, contents of texmf-dist from auctex is not linked into resulting TeXLive-linkdir.

How should one make an extension package compatible with texLiveAggregationFun?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8604
