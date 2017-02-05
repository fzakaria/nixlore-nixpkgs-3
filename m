From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: 2016-01-12 -> 2017-02-03
Date: Sun, 05 Feb 2017 21:56:18 +0000
Message-ID: <22463.c277552975@nixpkgs.nixlore.dev>
In-Reply-To: <22463@nixpkgs.nixlore.dev>
References: <22463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22463#issuecomment-277552975
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR makes ycmd copy all its third party dependencies to the output. This includes a couple of python packages as well as _source code_ for racerd, gocode, godef, and OmniSharp. (This adds additional 42M to the package size.) Is there any good reason for doing so?

I'm also not sure how this fixes https://github.com/NixOS/nixpkgs/issues/14349, because python scripts are still wrapped in bash scripts.
