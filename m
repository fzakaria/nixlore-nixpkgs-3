From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLiveLatexXColor (and thus texLiveBeamer and texLiveFull) fail to build
Date: Fri, 21 Aug 2015 08:57:07 +0000
Message-ID: <9318.c133339166@nixpkgs.nixlore.dev>
In-Reply-To: <9318@nixpkgs.nixlore.dev>
References: <9318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9318#issuecomment-133339166
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, not so strange. Output path hash is the same, `/nix/store/iwvxvrm33rwnpg8ms5ih416drb0mpvla-texlive-latex-xcolor-2007`, so it's only some changes in fixed-output derivations, I think, which shouldn't matter at all.

It might be that the build is broken without chrooting.
