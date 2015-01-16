From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell-ng: don't use cpphs by default on darwin
Date: Fri, 16 Jan 2015 19:16:33 +0000
Message-ID: <5792.c70306160@nixpkgs.nixlore.dev>
In-Reply-To: <5792@nixpkgs.nixlore.dev>
References: <5792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5792#issuecomment-70306160
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's my understanding of the situation, yes. We'll either need to use `cpphs`, or build 7.6 with `--with-gcc=gcc-clang-wrapper` as I've done for `742Binary`.
