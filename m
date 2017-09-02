From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfcrop, contained in texlive's collection-binextra misses a runtime dependency to ghostscript
Date: Sat, 02 Sep 2017 07:03:15 +0000
Message-ID: <28411.c326727129@nixpkgs.nixlore.dev>
In-Reply-To: <28411@nixpkgs.nixlore.dev>
References: <28411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28411#issuecomment-326727129
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's another nice way, but it would be a bit more complicated, because now all non-compiled TeX Live packages are fixed-output derivations.  That has an advantage that they will never need "rebuild", whatever changes happen in nixpkgs.
