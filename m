From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfcrop, contained in texlive's collection-binextra misses a runtime dependency to ghostscript
Date: Sun, 03 Sep 2017 08:16:51 +0000
Message-ID: <28411.c326791079@nixpkgs.nixlore.dev>
In-Reply-To: <28411@nixpkgs.nixlore.dev>
References: <28411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28411#issuecomment-326791079
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe [around here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive/default.nix#L41); I don't directly see an easy way of doing it with the current texlive nix-expressions, and I'm personally not motivated enough to try ATM.
