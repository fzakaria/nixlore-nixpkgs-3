From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *** abort because of serious configure-time warning from Cabal
Date: Fri, 05 Feb 2021 13:43:20 +0000
Message-ID: <32586.c774040622@nixpkgs.nixlore.dev>
In-Reply-To: <32586@nixpkgs.nixlore.dev>
References: <32586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32586#issuecomment-774040622
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by the "compiler offering" a version of a package?

`ghc` comes with a set of libraries, like `containers-0.6.2.1` in `ghc-8.10.3`, for example. Linking non-trivial applications with a different version of `containers` than the one provided by `ghc` is problematic and should best be avoided if possible.
