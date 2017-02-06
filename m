From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: 2016-01-12 -> 2017-02-03
Date: Mon, 06 Feb 2017 21:36:32 +0000
Message-ID: <22463.c277821479@nixpkgs.nixlore.dev>
In-Reply-To: <22463@nixpkgs.nixlore.dev>
References: <22463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22463#issuecomment-277821479
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this was rushed. Apologies. 

Declining in favor of the PR from @cstrahan.

As a side note, @rasendubi the `__main__.py` output from this expression is definitely not wrapped in a bash script (or at least the one installed into my `~/.nix-profile/bin`), but the path is also no longer modified.
