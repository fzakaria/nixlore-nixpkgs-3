From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: in zero context, cabal-install elects ghc-mod-0.3.0, against the current 5.2.1.2
Date: Thu, 02 Apr 2015 09:36:54 +0000
Message-ID: <7131.c88843722@nixpkgs.nixlore.dev>
In-Reply-To: <7131@nixpkgs.nixlore.dev>
References: <7131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7131#issuecomment-88843722
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cabal-install` constructs an install plan so that the dependency constraints of every to-be-installed package fit together. Apparently, newer versions of `ghc-mod` have requirements that are incompatible with with the package set you've requested.
