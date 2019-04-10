From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 8 fails to build on MacOS Mojave
Date: Wed, 10 Apr 2019 22:34:34 +0000
Message-ID: <59241.c481891243@nixpkgs.nixlore.dev>
In-Reply-To: <59241@nixpkgs.nixlore.dev>
References: <59241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59241#issuecomment-481891243
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think substitutes have the same hash, but if you had a substitute available then requesting installation of `compiler-rt` directly should still get you the substitute (unless the attribute for `compiler-rt` you listed is not the same as what `clang_8` uses). But I don't know enough about Nix to talk about this definitively.
