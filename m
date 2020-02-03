From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive fails to build after poppler update
Date: Mon, 03 Feb 2020 18:28:04 +0000
Message-ID: <79170.c581551051@nixpkgs.nixlore.dev>
In-Reply-To: <79170@nixpkgs.nixlore.dev>
References: <79170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79170#issuecomment-581551051
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it looks like they fixed it by moving to an r6 version of texlive?

No, that's versioning of gentoo-specific tarball with patches, currently http://distfiles.gentoo.org/distfiles/texlive-core-patches-2019-7.tar.xz and their workaround is in texlive-core-2019-poppler084.patch inside.
