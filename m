From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc: Add rust documentation
Date: Mon, 06 Mar 2017 15:11:04 +0000
Message-ID: <23510.rc104435378@nixpkgs.nixlore.dev>
In-Reply-To: <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev> <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510#discussion_r104435378
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -56,21 +56,4 @@ To install the beta or nightly channel, "stable" should be substituted by
> [...]
> -) to extract the sha256 and the location of all the packages indexed by the
> -manifest file.  Then,
> -[some logic](https://github.com/mozilla/nixpkgs-mozilla/blob/master/rust-overlay.nix)
> -is used to convert the `*.toml` file into proper derivations which are used to
> -pull the prebuilt binaries and to change the interpreter of the binaries using
> -patchelf.
> -
> +The overlay automatically update itself as it uses the same source as [rustup](https://www.rustup.rs/).

Do you think I skipped something important in this sentence?
