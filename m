From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catch: 1.5.0 -> 1.7.0
Date: Thu, 02 Feb 2017 21:33:06 +0000
Message-ID: <22385.c277090837@nixpkgs.nixlore.dev>
In-Reply-To: <22385@nixpkgs.nixlore.dev>
References: <22385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22385#issuecomment-277090837
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo: Oh, you pushed this while I was still working on it.
BTW: The new version 1.7.0 has got a cmake install target. (It however differs a bit from the current nix-packaging, in that it installs to `include/catch/catch.hpp` instead of `include/catch.hpp`)
