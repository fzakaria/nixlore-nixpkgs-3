From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox can't find libnotify.so.4, falls back to XUL popups
Date: Sun, 18 Sep 2016 17:54:07 +0000
Message-ID: <18712.c247862501@nixpkgs.nixlore.dev>
In-Reply-To: <18712@nixpkgs.nixlore.dev>
References: <18712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18712#issuecomment-247862501
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to backport the patches from v50 to v48 in my branch here: https://github.com/drdaeman/nixpkgs/commit/4fbdf15de47955c939c077f74189d0220def106e

Haven't tested it much yet, but seem to work for me.
