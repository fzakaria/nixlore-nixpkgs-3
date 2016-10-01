From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: add an option to install the C source
Date: Sat, 01 Oct 2016 00:38:06 +0000
Message-ID: <18985.c250881347@nixpkgs.nixlore.dev>
In-Reply-To: <18985@nixpkgs.nixlore.dev>
References: <18985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18985#issuecomment-250881347
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`emacs.src` will give you the tarball containing all the sources plus licence, Makefile etc. What we are after here is a small subset of it, just the C source, untarred, with some configuration to let emacs expose it to the user seamlessly. With this in place, you just install emacs, and with one keybinding (M-., if you were curious ;-)) you can find the location of any lisp or C definition. The lisp part was already there, and we are just putting the C part in place.
