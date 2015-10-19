From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: deps for minted
Date: Mon, 19 Oct 2015 13:55:04 +0000
Message-ID: <10478.c149219880@nixpkgs.nixlore.dev>
In-Reply-To: <10478@nixpkgs.nixlore.dev>
References: <10478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10478#issuecomment-149219880
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's generated from dependencies specified by upstream TeX Live. _Minted_ has no dependencies in that file. ftp://tug.ctan.org/pub/tex/historic/systems/texlive/2015/tlnet-final/tlpkg/texlive.tlpdb.xz I believe CTAN stuff itself provides no dependency information.

However, the generated data can be overridden, and it's already used for a few packages. I don't know how to best handle the external stuff. Is it calling the binaries somehow during LaTeX compilation?
