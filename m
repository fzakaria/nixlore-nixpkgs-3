From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 30 Nov 2017 13:24:35 +0000
Message-ID: <31150.rc154072877@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc154070918@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc154070918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154072877
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -57,6 +57,154 @@ checksum can be then take from the failed build.
> [...]
> +`<nixpkgs/pkgs/build-support/rust/defaultCrateOverrides.nix>`.
> +
> +Starting from that file, one can add more overrides, to add features
> +or build inputs, as follows:
> +
> +```
> +let
> +  defaultOverrides = callPackage <nixpkgs/pkgs/build-support/rust/defaultCrateOverrides.nix> {};

I'm not sure I understood your comment correctly, is my latest commit a fix? A "package attribute" would be an attribute of `pkgs`, or of `carnix` itself?
