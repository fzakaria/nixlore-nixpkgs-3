From: "alexbiehl" <alexbiehl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell builder: Use $abi/$libname as --libsubdir
Date: Thu, 19 Jul 2018 17:49:08 +0000
Message-ID: <42224.c406360319@nixpkgs.nixlore.dev>
In-Reply-To: <42224@nixpkgs.nixlore.dev>
References: <42224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42224#issuecomment-406360319
X-GitHub-Login: alexbiehl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy correct. We didn't find any error, yet. But I don't know really know which parts of nixpkgs are stressed in our nix infrastructure. Specifically, I don't know if we use something like `ghcWithPackages` or `ghcWithHoogle`.
