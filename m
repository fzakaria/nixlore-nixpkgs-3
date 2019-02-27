From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Wed, 27 Feb 2019 18:57:02 +0000
Message-ID: <52255.c467986381@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-467986381
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just use enableSeparateDebugInfo for all compilers? That way we don’t have to build every compiler 2 times. Those patches should be okay even when you don’t want dwarf symbols.
