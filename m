From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc: Add rust documentation
Date: Sun, 05 Mar 2017 21:56:19 +0000
Message-ID: <23510.rc104325695@nixpkgs.nixlore.dev>
In-Reply-To: <23510.rc104310309@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev> <23510.rc104310309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510#discussion_r104325695
X-GitHub-Login: Mic92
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

While crates are not precompiled there is `buildRustPackage` to build Rust projects:

```
$ ag buildRustPackage | wc -l       
27
```
