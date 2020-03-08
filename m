From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Sun, 08 Mar 2020 13:38:40 +0000
Message-ID: <82051.c596206812@nixpkgs.nixlore.dev>
In-Reply-To: <82051@nixpkgs.nixlore.dev>
References: <82051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82051#issuecomment-596206812
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `executable` flag in fetchurl changes the hash algorithm to `recursive` to include the executable metadata. see [fetchurl/default.nix][].

[fetchurl/default.nix]: https://github.com/NixOS/nixpkgs/blob/d7a68e9bce3ceb302aa12e4339cce119575cbd33/pkgs/build-support/fetchurl/default.nix#L137
