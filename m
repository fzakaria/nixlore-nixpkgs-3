From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/httpd: extraSubservices cleanup
Date: Sun, 18 Aug 2019 12:19:44 +0000
Message-ID: <66492.c522316994@nixpkgs.nixlore.dev>
In-Reply-To: <66492@nixpkgs.nixlore.dev>
References: <66492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66492#issuecomment-522316994
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on removing unmaintained cruft!

I would like us to consider what we can do about making web services more generic.

I have a feeling all Python applications using `wsgi` could be abstracted in a way that allows the end user of the module to plug it into _any_ web server that supports the `wsgi` protocol.

The same goes for `cgi`, reverse proxies and so on.
