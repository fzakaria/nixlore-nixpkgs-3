From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt4 deprecation tracking issue
Date: Sun, 22 Jul 2018 11:44:08 +0000
Message-ID: <33248.c406859670@nixpkgs.nixlore.dev>
In-Reply-To: <33248@nixpkgs.nixlore.dev>
References: <33248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33248#issuecomment-406859670
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally don't think we need to get rid of qt4.  My point is more like migrate as much to qt5 as possible; removing the rest doesn't seem to help much.  Still, in general I see value in some kind of distinction between well-maintained packages and the rest...

- [x] `vlc` is qt5 since https://github.com/NixOS/nixpkgs/pull/35124
