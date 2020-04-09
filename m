From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Thu, 09 Apr 2020 09:40:43 +0000
Message-ID: <84789.c611434695@nixpkgs.nixlore.dev>
In-Reply-To: <84789@nixpkgs.nixlore.dev>
References: <84789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84789#issuecomment-611434695
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this works as expected on master, I'll merge it.

We have to fix `Output limit exceeded` somehow by getting output under 2GB.
