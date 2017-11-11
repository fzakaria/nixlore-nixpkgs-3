From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sat, 11 Nov 2017 08:57:35 +0000
Message-ID: <31150.rc150379312@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150204248@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150204248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150379312
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,332 @@
> +# Copyright 2017 Pierre-Étienne Meunier

There is a maintainers list in `lib/maintainers.nix`, when you add yourself to a package as maintainer in `meta.maintainers`.
