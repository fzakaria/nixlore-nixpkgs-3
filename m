From: "currymj" <currymj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: wrong compiler?
Date: Fri, 09 Feb 2018 02:10:25 +0000
Message-ID: <34135.c364313519@nixpkgs.nixlore.dev>
In-Reply-To: <34135@nixpkgs.nixlore.dev>
References: <34135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34135#issuecomment-364313519
X-GitHub-Login: currymj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's lots of `.so` files for LLVM (v 3.9), gcc/gfortran etc, under `lib/julia`. I'm a new enough nix user that I'm not sure how to find the actual compiled libraries, but that sounds viable. It should be enough to just download from the website.
