From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Sat, 08 Sep 2018 18:04:10 +0000
Message-ID: <46362.rc216136902@nixpkgs.nixlore.dev>
In-Reply-To: <46362.patch.f20b229aa19e@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev> <46362.patch.f20b229aa19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#discussion_r216136902
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -64,6 +65,14 @@ When the `Cargo.lock`, provided by upstream, is not in sync with the
>  added in `cargoPatches` will also be prepended to the patches in `patches` at
>  build-time.
>  
> +The `useRealVendorConfig` parameter tells cargo-vendor to include a Cargo

Do we really have an incompatibility compared to the current state? Is the output different for packages that build at the moment? I would like to enable this by default otherwise.
