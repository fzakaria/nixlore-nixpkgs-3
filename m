From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 8 fails to build on MacOS Mojave
Date: Wed, 10 Apr 2019 21:59:31 +0000
Message-ID: <59241.c481882941@nixpkgs.nixlore.dev>
In-Reply-To: <59241@nixpkgs.nixlore.dev>
References: <59241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59241#issuecomment-481882941
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just using `nix-env -iA nixpkgs.clang_8`. Using `nix-env -i nixpkgs.llvmPackages_8.clang` still gives me the same errors though.

Now I'm wondering if somehow you have a substitute available for `compiler-rt` that isn't available for me, though I can't think of why that would be.
