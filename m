From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Thu, 15 Jun 2017 12:10:28 +0000
Message-ID: <26546.c308712015@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-308712015
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the option `adminAddr` is enforced so that you pass in an email address.

are you packaging `bugzilla` as a `submodule` for `httpd`? have a look at this mediawiki example:

https://web.archive.org/web/20160829175239/https://nixos.org/wiki/MediaWiki
