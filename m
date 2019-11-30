From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.yelp-xsl: 3.34.0 -> 3.34.2
Date: Sat, 30 Nov 2019 14:15:04 +0000
Message-ID: <74697.c559973005@nixpkgs.nixlore.dev>
In-Reply-To: <74697@nixpkgs.nixlore.dev>
References: <74697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74697#issuecomment-559973005
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output trees are the same except for hashes and version changes. There are supposed to be translation changes but the package output does not seem to contain locales. (Looks like it is help localization and we do not build help.)

https://ftp.gnome.org/pub/GNOME/sources/yelp-xsl/3.34/yelp-xsl-3.34.2.news
