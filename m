From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf 2.31.7 does not build on Darwin
Date: Wed, 30 Sep 2015 15:36:28 +0000
Message-ID: <10136.c144449149@nixpkgs.nixlore.dev>
In-Reply-To: <10136@nixpkgs.nixlore.dev>
References: <10136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10136#issuecomment-144449149
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for disabling the `gdk-pixbuf` tests.  That has been one of the most fragile expressions I've ever used on Darwin, as the tests sometimes fail without reason.  However, 2.31.6 does build reliably so far.
