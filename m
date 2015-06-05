From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt webkit for qt4 is very old, upgrade to community version of qtwebkit for qt4
Date: Fri, 05 Jun 2015 12:56:27 +0000
Message-ID: <8187.c109284427@nixpkgs.nixlore.dev>
In-Reply-To: <8187@nixpkgs.nixlore.dev>
References: <8187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8187#issuecomment-109284427
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading packages to qt5 is a lot of work and might not even be desired for upstream packages. The package which would need the newer qtwebkit is blink.
I would think that the adapted branch has a drop in replacement for the webkit directory.
