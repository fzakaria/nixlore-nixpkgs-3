From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Noto fonts
Date: Sun, 31 Jan 2016 11:12:39 +0000
Message-ID: <9949.c177468579@nixpkgs.nixlore.dev>
In-Reply-To: <9949@nixpkgs.nixlore.dev>
References: <9949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9949#issuecomment-177468579
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about splitting out the "croscore" fonts (<6 MB), similarly to what many distributions do, and having them among the fonts we include by default? At a glance they seem to be the currently best fonts that are metric-compatible with the old MS fonts https://en.wikipedia.org/wiki/Croscore_fonts. (kind-of superseding the "liberation" fonts) EDITED to be clearer.
