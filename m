From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple outputs for haskell ecosystem
Date: Wed, 14 Jun 2017 13:58:51 +0000
Message-ID: <4504.c308439768@nixpkgs.nixlore.dev>
In-Reply-To: <4504@nixpkgs.nixlore.dev>
References: <4504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4504#issuecomment-308439768
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd hope we can split `libdir` and `prefix`.

With dead code elimination, most of the stuff in `Paths_pkgname` should be stripped out. If `libdir` is used then in `Paths_pkgname` is a very edge case we can fix per package.
