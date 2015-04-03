From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtmpdump: build on Darwin
Date: Fri, 03 Apr 2015 17:36:17 +0000
Message-ID: <7155.c89370749@nixpkgs.nixlore.dev>
In-Reply-To: <7155@nixpkgs.nixlore.dev>
References: <7155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7155#issuecomment-89370749
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These can be set in `makeFlags`, patching the make file shouldn't be necessary.

e.g. the way we already override crypto to use gnutls instead of openssl by default.
http://repo.or.cz/w/rtmpdump.git/blob/HEAD:/Makefile
