From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Sun, 04 Oct 2020 19:30:16 +0000
Message-ID: <287.c703304101@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-703304101
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I have of course consulted the manual. As a new Nixos-user I find the relevant section perplexingly complicated. 

Let me lay out the use-cases that I personally have. As a long-time TeX-user I have a accumulated a variety of documents that use various packages. My ability to process them is like a test-bed to see if Nixos is for me.

E.g.
https://ctan.org/pkg/memoir (which is in TL)
https://ctan.org/pkg/acrotex (which is not in TL)

Although _memoir_ is contained in TL, it cannot be found using https://search.nixos.org/packages?query=memoir.
Thus it remains unclear what to do to install the memoir-package. I think installing Texlive-full, just to be sure is not a nice solution.

The package _acrotex_ is not in TL (although the license seems to be a free one, I guess: The LaTeX Project Public License).
I have no clue how to adapt the recipe in the manual (15.22.2)  to install it. When including the package in Miktex, the necessary dependencies are downloaded and installed automatically. I wonder if the Miktex-package format could be used cross-platform  (for non-binary-package).

That being said, I was wondering where the transition from TL-2019 to TL-2020 is being coordinated. I found  comments in  https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive/default.nix that seem to indicate that people are working on it, but I can't see what's necessary... 

Related: #17748 #11893 #21334 #287
