From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 26 Aug 2015 06:33:48 +0000
Message-ID: <287.c134857484@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-134857484
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: [CTAN won't mirror](http://tug.org/pipermail/tldistro/2015q3/000255.html) a stable version of individual tarballs; will it be acceptable for our hashedMirror to cover at least the most important parts? I expect ~100-200 MB (shared for all platforms, stdenvs, etc.). For the rest, I expect this slow URL will suffice: ftp://tug.ctan.org/pub/tex/historic/systems/texlive/2015/tlnet-final/ (at least for me it's slow).
