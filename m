From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc: Add rust documentation
Date: Sun, 05 Mar 2017 11:26:33 +0000
Message-ID: <23510.rc104310309@nixpkgs.nixlore.dev>
In-Reply-To: <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev> <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510#discussion_r104310309
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -0,0 +1,73 @@
> [...]
> +date: 2017-03-05
> +---
> +
> +# User's Guide to the Rust Infrastructure
> +
> +Rust is packaged with nixpkgs, although there are no rust crates packaged in
> +nixpkgs.
> +Therefor, one has to use `cargo` directly.

I have not tried it yet, but maybe it might be worth to add a reference to https://github.com/fractalide/nixcrates
