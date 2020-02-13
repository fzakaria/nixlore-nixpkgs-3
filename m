From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: Expose build options, enable JIT debug module
Date: Thu, 13 Feb 2020 15:43:27 +0000
Message-ID: <79194.c585823149@nixpkgs.nixlore.dev>
In-Reply-To: <79194@nixpkgs.nixlore.dev>
References: <79194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79194#issuecomment-585823149
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no real reason not to expose all the options, though. They're not likely to change.

It makes the nix derivation harder to read for a usecase that may benefit 1% of the use cases. But you convinced me anyway and as you've been pretty helpful in the past, I know you'll make good use of these options. Let's fix the valgrind option and merge.
