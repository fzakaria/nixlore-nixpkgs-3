From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-git miss libLLVM.so
Date: Fri, 25 Nov 2016 12:20:24 +0000
Message-ID: <19472.c262945847@nixpkgs.nixlore.dev>
In-Reply-To: <19472@nixpkgs.nixlore.dev>
References: <19472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19472#issuecomment-262945847
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not "user experience". It's broken even with nix-env -iA nixos.julia-git

The library is under $out/lib/julia
