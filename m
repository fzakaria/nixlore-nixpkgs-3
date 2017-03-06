From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc: Add rust documentation
Date: Mon, 06 Mar 2017 10:14:57 +0000
Message-ID: <23510.rc104380768@nixpkgs.nixlore.dev>
In-Reply-To: <23510.rc104325766@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev> <23510.rc104325766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510#discussion_r104380768
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -0,0 +1,73 @@
> [...]
> +This section explains how the overlay works.
> +
> +This overlay should auto-update it-self as if you were running rustup
> +each time you go through the rustChannels attributes.  It works by
> +using the fetchurl builtin function to pull the same file as rustup do
> +through https.
> +
> +The `*.toml` manifest file is then parsed (yes,

That seems to be a good point. Do you want me to remove this paragraph?
