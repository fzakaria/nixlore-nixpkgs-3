From: "LemmingAvalanche" <LemmingAvalanche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc: Add rust documentation
Date: Sun, 19 Mar 2017 16:53:49 +0000
Message-ID: <23510.rc106811970@nixpkgs.nixlore.dev>
In-Reply-To: <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev> <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510#discussion_r106811970
X-GitHub-Login: LemmingAvalanche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -0,0 +1,91 @@
> [...]
> +```
> +
> +`buildRustPackage` requires a `depsSha256` attribute which is computed over
> +all crate sources of this package. Currently it is obtained by inserting a
> +fake checksum into the expression and building the package once. The correct
> +checksum can be then take from the failed build.
> +
> +To install creates with nix there is also an experimental project called

Typo “creates”.
