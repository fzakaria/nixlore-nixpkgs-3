From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc: Add rust documentation
Date: Sun, 05 Mar 2017 21:58:48 +0000
Message-ID: <23510.rc104325766@nixpkgs.nixlore.dev>
In-Reply-To: <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev> <23510.patch.c7495cb6a0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510#discussion_r104325766
X-GitHub-Login: Mic92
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

Is the second paragraph here relevant to end users? I guess educated nix user can figure it out on their own how it works in detail, while it is too low level for the others.
