From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfcrop, contained in texlive's collection-binextra misses a runtime dependency to ghostscript
Date: Sat, 02 Sep 2017 11:39:26 +0000
Message-ID: <28411.c326739076@nixpkgs.nixlore.dev>
In-Reply-To: <28411@nixpkgs.nixlore.dev>
References: <28411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28411#issuecomment-326739076
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not possible to refer to ghostscript from a fixed-output derivation.

Ah I understand now.

How can we make a derivation that takes the fixed-output one? If this is too complicated/time consuming, then that's fair. :+1:
