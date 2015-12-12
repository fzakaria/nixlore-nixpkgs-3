From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma's Breeze icon theme does not work in some applications
Date: Sat, 12 Dec 2015 01:21:34 +0000
Message-ID: <10758.c164093370@nixpkgs.nixlore.dev>
In-Reply-To: <10758@nixpkgs.nixlore.dev>
References: <10758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10758#issuecomment-164093370
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I need to add `librsvg` to the `loaders.cache` for `gdk_pixbuf`. @edolstra Is it possible to do this at runtime somehow?
