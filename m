From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Thu, 07 Jun 2018 00:16:17 +0000
Message-ID: <41589.c395253218@nixpkgs.nixlore.dev>
In-Reply-To: <41589@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#issuecomment-395253218
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to get this to work: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-360288678

I'd like `nix-env -iA clang` (it installs clang-wrapper-5.0.2 right now) to install a clang compiler that can be used outside of nixpkgs.

According to the discussion in #30670 we should have an wrapper for clang being used outside of nixpkgs, then nixpkgs can used the unwrapped one? I thought that was already the case with `wrapCC`? Or is that a different kind of wrapper?
