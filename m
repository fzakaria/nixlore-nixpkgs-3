From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.16 -> 1.37.34
Date: Fri, 16 Mar 2018 19:51:04 +0000
Message-ID: <35636.c373826355@nixpkgs.nixlore.dev>
In-Reply-To: <35636@nixpkgs.nixlore.dev>
References: <35636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35636#issuecomment-373826355
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight Looks like this might be the culprit:

https://github.com/NixOS/nixpkgs/blob/5f020d5627789ce77b2997e360ece984c261bce7/pkgs/development/libraries/zlib/default.nix#L53

This was introduced in @Ericson2314's cross compiling patches.
