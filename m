From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sun, 12 Nov 2017 04:27:14 +0000
Message-ID: <31150.rc150399895@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150394863@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150394863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150399895
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -57,6 +57,83 @@ checksum can be then take from the failed build.
> [...]
> +  hello_0_1_0 = hello_0_1_0_ {};
> +}
> +```
> +
> +In particular, note that the argument given as `--src` is copied
> +verbatim to the source.  If we look at a more complicated
> +dependencies, for instance by adding a single line `libc="*"` to our
> +`Cargo.toml`, we get the following `hello.nix`:

@Mic92  Last time (a few months ago) I tried to run this code without dependencies in toml file it didn't work.
