From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple outputs for haskell ecosystem
Date: Tue, 14 Jun 2016 16:47:27 +0000
Message-ID: <4504.c225943157@nixpkgs.nixlore.dev>
In-Reply-To: <4504@nixpkgs.nixlore.dev>
References: <4504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4504#issuecomment-225943157
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, Cabal used to implode when you tried to run builds that produce dynamic libraries only. Not sure how well recent version fare in that regard. Also, static libraries are very useful to produce binaries that don't depend on GHC at runtime.
