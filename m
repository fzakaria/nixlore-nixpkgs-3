From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: support building with integer-simple
Date: Thu, 02 Feb 2017 09:51:00 +0000
Message-ID: <22121.c276912832@nixpkgs.nixlore.dev>
In-Reply-To: <22121@nixpkgs.nixlore.dev>
References: <22121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22121#issuecomment-276912832
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The integer-simple variant of GHC 7.6.3 does not compile: http://hydra.nixos.org/build/47389866/nixlog/1/raw. There is some code that expects functions like `divInteger` which appear to be missing.
